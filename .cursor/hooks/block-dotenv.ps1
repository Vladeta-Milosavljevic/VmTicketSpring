$raw = [Console]::In.ReadToEnd()
$command = ""
if ($raw) {
  $command = ($raw | ConvertFrom-Json).command
}

if ($command -match '(^|[\\/\s"''])\.env(\.|$|\s|"|'')') {
  '{"permission":"deny","user_message":"Blocked a command that reads an env file.","agent_message":"Do not read or print .env files."}'
  exit 0
}

'{"permission":"allow"}'
exit 0
