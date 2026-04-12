$edge = "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"

if (-not (Test-Path $edge)) {
    Write-Error "Microsoft Edge was not found at $edge"
    exit 1
}

$shots = @(
    @{ Path = "LabEx6\\step_d-1.png"; Url = "http://147.182.144.203/directory_traversal_part1.php?q=hello" },
    @{ Path = "LabEx6\\step_d-4.png"; Url = "http://147.182.144.203/directory_traversal_part1.php?q=../../" },
    @{ Path = "LabEx6\\step_d-5.png"; Url = "http://147.182.144.203/directory_traversal_part2.php?q=%2e%2e%2f" },
    @{ Path = "LabEx6\\step_h.png"; Url = "view-source:http://147.182.144.203/accounts.php" },
    @{ Path = "LabEx7\\sending_info_to_app_1.png"; Url = "http://147.182.144.203/vul_xss_reflected.php?q=cybersecurity" },
    @{ Path = "LabEx7\\sending_info_to_app_2.png"; Url = "http://147.182.144.203/vul_xss_reflected.php?q=%3Cscript%3Ealert(1)%3C%2Fscript%3E" },
    @{ Path = "LabEx7\\sending_info_to_app_3.png"; Url = "http://147.182.144.203/vul_xss_dom.php?q=cybersecurity" },
    @{ Path = "LabEx7\\sending_info_to_app_4.png"; Url = "http://147.182.144.203/vul_xss_dom.php?q=%3Cscript%3Ealert(1)%3C%2Fscript%3E" }
)

foreach ($shot in $shots) {
    $target = Join-Path $PSScriptRoot $shot.Path
    $folder = Split-Path $target -Parent

    if (-not (Test-Path $folder)) {
        New-Item -ItemType Directory -Path $folder | Out-Null
    }

    & $edge --headless=new --disable-gpu "--screenshot=$target" "--window-size=1440,1200" $shot.Url
    Write-Host "Saved $target"
}
