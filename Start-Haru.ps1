$ErrorActionPreference = 'Stop'
& "$PSScriptRoot\.venv-haru\Scripts\python.exe" -m haru.server --model "$PSScriptRoot\Haru-4B.local" --device cuda @args
exit $LASTEXITCODE
