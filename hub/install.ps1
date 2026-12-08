# 집 PC / 사무실 PC 에서 한 번 실행: 허브를 받고 스킬을 전역(~/.claude/skills)에 연결
# 사용: PowerShell 에서  powershell -ExecutionPolicy Bypass -File install.ps1
$ErrorActionPreference = "Stop"
$Hub = if ($env:CLAUDE_HUB) { $env:CLAUDE_HUB } else { Join-Path $env:USERPROFILE "claude-hub" }
if (-not (Test-Path $Hub)) {
  git clone https://github.com/kwonyujin119/claude-hub.git $Hub
} else {
  git -C $Hub pull --rebase
}
[Environment]::SetEnvironmentVariable("CLAUDE_HUB", $Hub, "User")
$Dst = Join-Path $env:USERPROFILE ".claude\skills"
New-Item -ItemType Directory -Force -Path $Dst | Out-Null
Get-ChildItem (Join-Path $Hub ".claude\skills") -Directory | ForEach-Object {
  $link = Join-Path $Dst $_.Name
  if (Test-Path $link) {
    $item = Get-Item $link -Force
    if ($item.LinkType -eq "Junction") { Remove-Item $link -Force } else { Write-Host "건너뜀(같은 이름의 일반 폴더 있음): $link"; return }
  }
  New-Item -ItemType Junction -Path $link -Target $_.FullName | Out-Null   # 관리자 권한 불필요
  Write-Host "연결: /$($_.Name)"
}
# 이름이 바뀌어 허브에서 사라진 스킬의 옛 연결(정션) 정리
$HubSkills = (Resolve-Path (Join-Path $Hub ".claude\skills")).Path
Get-ChildItem $Dst -Force | Where-Object { $_.LinkType -eq "Junction" } | ForEach-Object {
  $t = @($_.Target)[0]
  if ($t -and $t.StartsWith($HubSkills) -and -not (Test-Path $t)) { Remove-Item $_.FullName -Force; Write-Host "정리: /$($_.Name) (옛 이름)" }
}
Write-Host "완료. 새 Claude Code 세션부터 /handoff /takeover 를 쓸 수 있습니다. 스킬 갱신은 git -C `"$Hub`" pull 만 하면 됩니다."
