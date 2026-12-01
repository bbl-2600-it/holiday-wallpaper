# Copies the wallpaper to the GPO share and sets it for all users.
# Reads settings from config.ini. Do not run this from your own laptop, Darren.
$cfg = Get-Content .\config.ini | ConvertFrom-StringData
Copy-Item .\wallpaper.png -Destination $cfg.share -Force
Write-Host "Wallpaper staged to $($cfg.share). Holiday cheer deployed."
