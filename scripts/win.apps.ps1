# Installs Windows Apps

# --- Update Source ---
Write-Host "Updating winget sources..." -ForegroundColor Cyan
winget source update

# --- Required apps list ---
$coreApps = @(
    "Microsoft.DotNet.SDK.6 -h"
    "Microsoft.DotNet.SDK.9 -h"
    "Git.Git -h"
    "OpenJS.NodeJS.LTS -h"
    "Microsoft.VisualStudioCode -h"
    "Microsoft.VisualStudio.2022.Professional -h"
    "ezwinports.make -h"
    "SecretsOPerationS.SOPS -h"
    "FiloSottile.age -h"
)

# --- Optional apps list ---
$optionalApps = @(
    "Microsoft.Edit -h"
    "7zip.7zip -h"
    "bluemars.ClipX -i"
)

# --- Function to install an app ---
function Install-App($entry) {
    $parts = $entry -split " "
    $package = $parts[0]
    $flag = $parts[1]

    Write-Host "Installing $package..." -ForegroundColor Yellow
    winget install -e $flag --id $package
}

# --- Install core apps ---
Write-Host "`nInstalling required apps..." -ForegroundColor Green
foreach ($app in $coreApps) {
    Install-App $app
}

# --- Prompt before each optional app ---
Write-Host "`nPrompting for optional apps..." -ForegroundColor Cyan
foreach ($app in $optionalApps) {
    $parts = $app -split " "
    $package = $parts[0]

    $response = Read-Host "Install optional app '$package'? (Y/N)"
    if ($response -match "^[Yy]") {
        Install-App $app
    } else {
        Write-Host "Skipped $package." -ForegroundColor DarkGray
    }
}
