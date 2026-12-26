# Leva as imagens de entrada\ para o mod (1140x696, corte central) e copia o mod para o jogo.
param(
  [string]$In = "$PSScriptRoot\entrada",
  [string]$Mod = "$PSScriptRoot\mod\pixel_illustrations_complete",
  [string]$Game = 'C:\Program Files (x86)\Steam\steamapps\common\Teamfight Manager2',
  [switch]$NoInstall
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$ids = 'clockmaker','goblin','gorgon','mimic','octopus_general','scarecrow','skeleton','witch'
$W = 1140; $H = 696
$art = Join-Path $Mod 'BanPickIllust'

New-Item -ItemType Directory -Force $In | Out-Null
foreach ($f in Get-ChildItem $In -File) {
  if ($ids -notcontains $f.BaseName) { Write-Warning "$($f.Name): nome desconhecido, ignorado"; continue }
  try { $src = [Drawing.Image]::FromFile($f.FullName) }
  catch { Write-Warning "$($f.Name): formato nao suportado, salve como PNG ou JPG"; continue }
  if ($src.Width -lt $W -or $src.Height -lt $H) { Write-Warning "$($f.Name): $($src.Width)x$($src.Height) e pequena, vai ser ampliada" }
  $k = [Math]::Max($W / $src.Width, $H / $src.Height)
  $cw = $W / $k; $ch = $H / $k
  $dst = New-Object Drawing.Bitmap $W, $H, ([Drawing.Imaging.PixelFormat]::Format32bppArgb)
  $g = [Drawing.Graphics]::FromImage($dst)
  $g.InterpolationMode = 'HighQualityBicubic'; $g.PixelOffsetMode = 'Half'
  # Sem isto, a borda sai semitransparente.
  $wrap = New-Object Drawing.Imaging.ImageAttributes; $wrap.SetWrapMode('TileFlipXY')
  $g.DrawImage($src, (New-Object Drawing.Rectangle 0, 0, $W, $H), [single](($src.Width - $cw) / 2), [single](($src.Height - $ch) / 2), [single]$cw, [single]$ch, 'Pixel', $wrap)
  $g.Dispose(); $src.Dispose()
  $dst.Save((Join-Path $art "$($f.BaseName.ToLower()).png"), [Drawing.Imaging.ImageFormat]::Png); $dst.Dispose()
  "$($f.BaseName): ok"
}

$missing = @($ids | Where-Object { -not (Test-Path (Join-Path $art "$_.png")) })
if ($missing) { "Faltam $($missing.Count): $($missing -join ', ')" } else { 'Completo: nenhum campeao sem arte.' }

if (-not $NoInstall) {
  if (-not (Test-Path "$Game\TeamfightManager2.exe")) { throw "Nao achei o jogo em $Game" }
  $dest = "$Game\mods\pixel_illustrations_complete"
  New-Item -ItemType Directory -Force "$dest\BanPickIllust" | Out-Null
  Copy-Item "$Mod\mod.mod_info" $dest -Force
  Copy-Item "$art\*.png" "$dest\BanPickIllust" -Force
  "Instalado em $dest"
}
