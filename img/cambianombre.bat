@echo off
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "Get-ChildItem -File | Where-Object { $_.BaseName -match '\((\d+)\)\s*$' } | ForEach-Object { " ^
  "  $nuevo = $matches[1] + $_.Extension; " ^
  "  if (Test-Path -LiteralPath (Join-Path $_.DirectoryName $nuevo)) { " ^
  "    Write-Host ('OMITIDO (ya existe): ' + $_.Name + ' -> ' + $nuevo) " ^
  "  } else { " ^
  "    Rename-Item -LiteralPath $_.FullName -NewName $nuevo " ^
  "  } " ^
  "}"
pause



