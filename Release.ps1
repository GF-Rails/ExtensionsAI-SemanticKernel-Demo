$ErrorActionPreference = 'Stop'

$root = $PSScriptRoot
$destination = 'C:\MyShare\Projects\Release\Demos\SemanticKernel'
$files = @(
	'README.md'
	'SemanticKernel-Demo.sln'
	'SemanticKernel-Demo.csproj'
	'Program.cs'
	'DemoChatService.cs'
	'DemoDatabase.cs'
)

foreach ($file in $files) {
	if (-not (Test-Path -LiteralPath (Join-Path $root $file) -PathType Leaf)) {
		throw "Release file not found: $file"
	}
}

dotnet build (Join-Path $root 'SemanticKernel-Demo.csproj') --configuration Release
if ($LASTEXITCODE -ne 0) {
	throw 'Release build failed.'
}

if (Test-Path -LiteralPath $destination) {
	$item = Get-Item -LiteralPath $destination -Force
	if (-not $item.PSIsContainer -or ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint)) {
		throw "Release destination must be a regular directory: $destination"
	}
	foreach ($item in Get-ChildItem -LiteralPath $destination -Force) {
		if ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
			throw "Release destination contains a reparse point: $($item.FullName)"
		}
		Remove-Item -LiteralPath $item.FullName -Recurse -Force
	}
}

New-Item -ItemType Directory -Path $destination -Force | Out-Null
foreach ($file in $files) {
	$source = Join-Path $root $file
	$target = Join-Path $destination $file
	Copy-Item -LiteralPath $source -Destination $target -Force
	if ((Get-FileHash -LiteralPath $source).Hash -ne (Get-FileHash -LiteralPath $target).Hash) {
		throw "Release file verification failed: $file"
	}
}

git add -A -- .gitignore README.md RELEASE-NOTES.md Release.ps1 SemanticKernel-Demo.sln SemanticKernel-Demo.csproj DataFence-SemanticKernel-Demo.sln DataFence-SemanticKernel-Demo.csproj Program.cs DemoChatService.cs DemoDatabase.cs
if ($LASTEXITCODE -ne 0) {
	throw 'Failed to stage release files.'
}
git diff --cached --quiet
if ($LASTEXITCODE -ne 0) {
	git commit -m "Update Semantic Kernel demo release 1.2.0"
	if ($LASTEXITCODE -ne 0) {
		throw 'Release commit failed.'
	}
}
git push origin main
if ($LASTEXITCODE -ne 0) {
	throw 'Push failed.'
}

Write-Host "Release verified: $destination"
