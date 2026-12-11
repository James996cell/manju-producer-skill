# 打包脚本：把技能包压成 dist/manju-producer.zip 和 dist/manju-producer.skill
# 用法：pwsh ./build.ps1

$ErrorActionPreference = 'Stop'

$root = $PSScriptRoot
$dist = Join-Path $root 'dist'
$staging = Join-Path $dist 'manju-producer'

if (Test-Path $dist) { Remove-Item $dist -Recurse -Force }
New-Item -ItemType Directory -Path $staging -Force | Out-Null

# 只打包技能本体，排除仓库文件
Copy-Item (Join-Path $root 'SKILL.md') $staging
Copy-Item (Join-Path $root 'references') (Join-Path $staging 'references') -Recurse

$zip = Join-Path $dist 'manju-producer.zip'
Compress-Archive -Path (Join-Path $staging '*') -DestinationPath $zip -CompressionLevel Optimal

$skill = Join-Path $dist 'manju-producer.skill'
Copy-Item $zip $skill

# 体积与文件数自检（TeleAgent：≤10MB，单文件≤1MB，文件数≤300）
$size = (Get-Item $zip).Length / 1MB
$files = Get-ChildItem $staging -Recurse -File
$maxFile = ($files | Measure-Object Length -Maximum).Maximum / 1MB

Write-Host ("包大小: {0:N2} MB" -f $size)
Write-Host ("文件数: {0}" -f $files.Count)
Write-Host ("最大单文件: {0:N2} MB" -f $maxFile)
if ($size -gt 10 -or $maxFile -gt 1 -or $files.Count -gt 300) {
    Write-Warning '超出 TeleAgent 导入限制，请精简内容后重试'
} else {
    Write-Host '符合 TeleAgent 导入限制 ✅'
}