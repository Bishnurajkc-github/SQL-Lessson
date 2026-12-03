# Run this script from the project root.
# It combines Markdown files under docs/ into one UTF-8 text export.

$ErrorActionPreference = 'Stop'

$projectRoot = (Get-Location).Path
$docsPath = Join-Path $projectRoot 'docs'
$outputPath = Join-Path $projectRoot 'all_docs_for_chatgpt.txt'

if (-not (Test-Path -LiteralPath $docsPath -PathType Container)) {
    throw "docs folder not found at $docsPath"
}

$docsRoot = (Resolve-Path -LiteralPath $docsPath).Path.TrimEnd([System.IO.Path]::DirectorySeparatorChar, [System.IO.Path]::AltDirectorySeparatorChar)
$markdownFiles = @(Get-ChildItem -LiteralPath $docsRoot -Filter '*.md' -File -Recurse | Sort-Object -Property FullName)

if ($markdownFiles.Count -eq 0) {
    throw "No Markdown files found under $docsRoot. The existing export was not changed."
}

$outputDirectory = Split-Path -Parent $outputPath
$runId = [guid]::NewGuid().ToString('N')
$tempOutputPath = Join-Path $outputDirectory ".all_docs_for_chatgpt.$runId.tmp"
$backupPath = Join-Path $outputDirectory "all_docs_for_chatgpt.$runId.bak"
$utf8NoBom = [System.Text.UTF8Encoding]::new($false)
$writer = $null

try {
    $writer = [System.IO.StreamWriter]::new($tempOutputPath, $false, $utf8NoBom)
    try {
        foreach ($file in $markdownFiles) {
            $relativePath = $file.FullName.Substring($docsRoot.Length).TrimStart([char[]]@('\', '/'))
            $content = Get-Content -LiteralPath $file.FullName -Raw -Encoding UTF8

            $writer.WriteLine()
            $writer.WriteLine('==================================================')
            $writer.WriteLine("FILE: $relativePath")
            $writer.WriteLine('==================================================')
            $writer.WriteLine()
            $writer.Write($content)

            if (-not $content.EndsWith("`n")) {
                $writer.WriteLine()
            }
        }

        $writer.Flush()
    }
    finally {
        if ($null -ne $writer) {
            $writer.Dispose()
        }
    }

    if (-not (Test-Path -LiteralPath $tempOutputPath -PathType Leaf) -or (Get-Item -LiteralPath $tempOutputPath).Length -eq 0) {
        throw 'The temporary export was not generated successfully. The existing export was not changed.'
    }

    if (Test-Path -LiteralPath $outputPath -PathType Leaf) {
        [System.IO.File]::Replace($tempOutputPath, $outputPath, $backupPath)
        Write-Host "Previous export backed up to: $backupPath"
    }
    else {
        [System.IO.File]::Move($tempOutputPath, $outputPath)
    }

    Write-Host ''
    Write-Host "Done. Created: $outputPath"
    Write-Host 'Opening file...'
    notepad $outputPath
}
finally {
    if (Test-Path -LiteralPath $tempOutputPath -PathType Leaf) {
        Remove-Item -LiteralPath $tempOutputPath -Force -ErrorAction SilentlyContinue
    }
}
