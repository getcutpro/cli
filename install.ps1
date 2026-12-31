# Installs the cutpro command: irm https://raw.githubusercontent.com/getcutpro/cli/main/install.ps1 | iex
# CUTPRO_INSTALL sets the folder and CUTPRO_VERSION a release, such as v0.1.0.
& {
	$ErrorActionPreference = 'Stop'
	$ProgressPreference = 'SilentlyContinue'
	$releases = 'https://github.com/getcutpro/cli/releases'
	$from = if ($env:CUTPRO_VERSION) { "$releases/download/$env:CUTPRO_VERSION" } else { "$releases/latest/download" }
	$folder = if ($env:CUTPRO_INSTALL) { $env:CUTPRO_INSTALL } else { Join-Path $env:LOCALAPPDATA 'cutpro' }
	$name = 'cutpro-windows-x64.zip'
	$work = Join-Path ([IO.Path]::GetTempPath()) ([Guid]::NewGuid())
	New-Item -ItemType Directory -Path $work | Out-Null
	try {
		Invoke-WebRequest -UseBasicParsing "$from/$name" -OutFile "$work/$name"
		Invoke-WebRequest -UseBasicParsing "$from/SHA256SUMS" -OutFile "$work/SHA256SUMS"
		$expected = (Get-Content "$work/SHA256SUMS" | Where-Object { $_ -like "*  $name" }) -split ' ' | Select-Object -First 1
		$actual = (Get-FileHash -Algorithm SHA256 "$work/$name").Hash
		if (-not $expected -or $expected -ne $actual) { throw 'The download does not match its checksum. Nothing was installed' }
		New-Item -ItemType Directory -Force -Path $folder | Out-Null
		Expand-Archive -Force "$work/$name" $folder
	} finally {
		Remove-Item -Recurse -Force $work
	}
	$path = [Environment]::GetEnvironmentVariable('Path', 'User')
	if (($path -split ';') -notcontains $folder) {
		[Environment]::SetEnvironmentVariable('Path', "$path;$folder", 'User')
		$env:Path = "$env:Path;$folder"
	}
	Write-Host "cutpro $(& "$folder/cutpro.exe" --version) is in $folder. Start with: cutpro login"
}
