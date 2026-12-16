<#
.SYNOPSIS
    Trien khai 1 lenh du an UMTJudge (Code + Du lieu SQLite/Testcases/Uploads) tu Windows len AWS EC2.
.EXAMPLE
    # Lan dau trien khai (mang theo toan bo du lieu SQLite, testcases, uploads):
    .\deploy\aws\deploy-to-ec2.ps1 -HostIp 13.212.xx.xx -KeyPath C:\Users\Thiennguyen\Downloads\umtjudge.pem

    # Cac lan cap nhat code sau (GIU NGUYEN du lieu dang chay tren AWS):
    .\deploy\aws\deploy-to-ec2.ps1 -HostIp 13.212.xx.xx -KeyPath C:\Users\Thiennguyen\Downloads\umtjudge.pem -SkipData

    # Khi co ten mien va muon bat tu dong HTTPS Let's Encrypt:
    .\deploy\aws\deploy-to-ec2.ps1 -HostIp 13.212.xx.xx -KeyPath C:\Users\Thiennguyen\Downloads\umtjudge.pem -SkipData -Domain judge.yourdomain.com
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$HostIp,

    [Parameter(Mandatory = $true)]
    [string]$KeyPath,

    [string]$RemoteUser = "ubuntu",
    [string]$RemoteDir = "/opt/umtjudge",
    [string]$Domain = "",
    [switch]$SkipData,
    [switch]$InstallLibreOffice
)

$ErrorActionPreference = "Stop"

$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..\..")).Path
$KeyResolved = (Resolve-Path $KeyPath).Path

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " UMTJudge -> AWS EC2 1-Click Deploy" -ForegroundColor Cyan
Write-Host " Target : $RemoteUser@${HostIp}:${RemoteDir}" -ForegroundColor Cyan
Write-Host " Data   : $(if ($SkipData) { 'SKIP (Giu nguyen DB tren AWS)' } else { 'SYNC SQLite + storage + uploads' })" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

foreach ($tool in @("ssh", "scp", "tar")) {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) {
        throw "Khong tim thay cong cu '$tool' trong PATH Windows."
    }
}

$SshOpts = @(
    "-i", $KeyResolved,
    "-o", "StrictHostKeyChecking=accept-new",
    "-o", "ServerAliveInterval=15",
    "-o", "ConnectTimeout=15"
)

# 1. Kiem tra ket noi SSH & cho EC2 UserData cai xong Docker (neu moi tao CloudFormation)
Write-Host "[1/5] Kiem tra ket noi SSH & trang thai Docker tren EC2..." -ForegroundColor Yellow
$readyScript = @'
set -e
echo "SSH_CONNECTED"
for i in $(seq 1 40); do
  if [ -f /opt/umtjudge/.ec2_bootstrap_done ] && command -v docker >/dev/null 2>&1; then
    echo "EC2_BOOTSTRAP_OK"
    exit 0
  fi
  echo "Dang cho EC2 hoan tat cai Docker ($i/40)..."
  sleep 5
done
if command -v docker >/dev/null 2>&1; then
  mkdir -p /opt/umtjudge/data/backups /opt/umtjudge/storage/testcases /opt/umtjudge/uploads/pdfs /opt/umtjudge/uploads/statements
  echo "EC2_DOCKER_OK"
  exit 0
fi
echo "ERROR: Docker chua san sang tren EC2." >&2
exit 1
'@
$readyScript = $readyScript -replace "`r`n", "`n"
$readyScript | & ssh @SshOpts "$RemoteUser@$HostIp" "bash -s"
if ($LASTEXITCODE -ne 0) { throw "Ket noi SSH hoac kiem tra Docker that bai." }

# 2. Dong goi ma nguon (loai tru node_modules, release, reports, .git...)
$TempDir = Join-Path $env:TEMP ("umtjudge_aws_deploy_" + [guid]::NewGuid().ToString("N").Substring(0, 8))
New-Item -ItemType Directory -Path $TempDir -Force | Out-Null
$CodeTar = Join-Path $TempDir "umtjudge-code.tar.gz"
$DataTar = Join-Path $TempDir "umtjudge-data.tar.gz"

try {
    Write-Host "[2/5] Dong goi ma nguon du an (loai bo file rac & build Windows)..." -ForegroundColor Yellow
    Push-Location $RepoRoot
    try {
        & tar -czf $CodeTar `
            --exclude="node_modules" `
            --exclude="dist" `
            --exclude="release" `
            --exclude="reports" `
            --exclude=".git" `
            --exclude=".agents" `
            --exclude="data" `
            --exclude="storage" `
            --exclude="uploads" `
            --exclude="backups" `
            --exclude="logs" `
            --exclude="HO_SO_KHKT" `
            --exclude="ECC" `
            --exclude="native-judge/target" `
            --exclude="*.mp4" `
            --exclude="*.exe" `
            --exclude="*.pem" `
            .
        if ($LASTEXITCODE -ne 0) { throw "Dong goi tar ma nguon that bai." }
    } finally {
        Pop-Location
    }
    $codeMB = [math]::Round((Get-Item $CodeTar).Length / 1MB, 2)
    Write-Host "      -> Da tao goi code: $codeMB MB" -ForegroundColor Green

    $hasDataTar = $false
    if (-not $SkipData) {
        $dataItems = @()
        foreach ($d in @("data", "storage", "uploads")) {
            if (Test-Path (Join-Path $RepoRoot $d)) {
                $dataItems += $d
            }
        }
        if ($dataItems.Count -gt 0) {
            Write-Host "[2b/5] Dong goi du lieu hien tai ($($dataItems -join ', '))..." -ForegroundColor Yellow
            Push-Location $RepoRoot
            try {
                & tar -czf $DataTar @dataItems
                if ($LASTEXITCODE -ne 0) { throw "Dong goi tar du lieu that bai." }
            } finally {
                Pop-Location
            }
            $hasDataTar = $true
            $dataMB = [math]::Round((Get-Item $DataTar).Length / 1MB, 2)
            Write-Host "      -> Da tao goi du lieu: $dataMB MB" -ForegroundColor Green
        }
    }

    # 3. Tai len EC2 qua SCP
    Write-Host "[3/5] Dang tai goi trien khai len EC2 ($HostIp)..." -ForegroundColor Yellow
    & scp @SshOpts $CodeTar "${RemoteUser}@${HostIp}:/tmp/umtjudge-code.tar.gz"
    if ($LASTEXITCODE -ne 0) { throw "Tai goi code len EC2 that bai." }

    if ($hasDataTar) {
        & scp @SshOpts $DataTar "${RemoteUser}@${HostIp}:/tmp/umtjudge-data.tar.gz"
        if ($LASTEXITCODE -ne 0) { throw "Tai goi du lieu len EC2 that bai." }
    }

    # 4. Giai nen, cau hinh .env, khoi chay Docker Compose tren EC2
    Write-Host "[4/5] Dang build Docker & khoi chay UMTJudge tren AWS EC2..." -ForegroundColor Yellow
    $siteAddr = if ($Domain.Trim()) { $Domain.Trim() } else { ":80" }
    $appUrl = if ($Domain.Trim()) { "https://$($Domain.Trim())" } else { "http://$HostIp" }
    $libreFlag = if ($InstallLibreOffice) { "true" } else { "false" }
    $syncDataFlag = if ($hasDataTar) { "true" } else { "false" }

    $remoteDeploy = @"
set -euo pipefail
mkdir -p "$RemoteDir"
cd "$RemoteDir"

# Dung container cu truoc khi ghi de SQLite de dam bao toan ven du lieu
if [ -f deploy/aws/docker-compose.aws.yml ]; then
  sudo docker compose -f deploy/aws/docker-compose.aws.yml down || true
fi

# Giai nen ma nguon moi
tar -xzf /tmp/umtjudge-code.tar.gz -C "$RemoteDir"
rm -f /tmp/umtjudge-code.tar.gz

# Sao luu SQLite cu (neu co) va nap du lieu moi
if [ "$syncDataFlag" = "true" ] && [ -f /tmp/umtjudge-data.tar.gz ]; then
  if [ -f "$RemoteDir/data/schooljudge.db" ]; then
    mkdir -p "$RemoteDir/data/backups"
    cp "$RemoteDir/data/schooljudge.db" "$RemoteDir/data/backups/pre_deploy_`$(date +%Y%m%d_%H%M%S).db"
  fi
  rm -f "$RemoteDir/data/schooljudge.db-wal" "$RemoteDir/data/schooljudge.db-shm"
  tar -xzf /tmp/umtjudge-data.tar.gz -C "$RemoteDir"
  rm -f /tmp/umtjudge-data.tar.gz "$RemoteDir/data/schooljudge.db-wal" "$RemoteDir/data/schooljudge.db-shm"
fi

mkdir -p "$RemoteDir/data/backups" "$RemoteDir/storage/testcases" "$RemoteDir/uploads/pdfs" "$RemoteDir/uploads/statements"

# Tao file .env chuan AWS SQLite
cat << 'ENVEOF' > "$RemoteDir/.env"
NODE_ENV=production
PORT=4000
SCHOOLJUDGE_DB_MODE=sqlite
APP_SITE_ADDRESS=$siteAddr
APP_DOMAIN=$Domain
APP_URL=$appUrl
INSTALL_LIBREOFFICE=$libreFlag
ENVEOF

# Build & khoi chay stack (app + caddy)
sudo docker compose --env-file "$RemoteDir/.env" -f deploy/aws/docker-compose.aws.yml up -d --build
sudo docker image prune -f >/dev/null 2>&1 || true

# Cho /api/ping san sang
for i in `$(seq 1 30); do
  if curl -fsS http://127.0.0.1:4000/api/ping >/dev/null 2>&1; then
    echo "HEALTHCHECK_PASSED"
    curl -fsS http://127.0.0.1:4000/api/ping
    echo ""
    exit 0
  fi
  sleep 2
done
echo "ERROR: App chua phan hoi /api/ping. Log gan nhat:" >&2
sudo docker compose -f deploy/aws/docker-compose.aws.yml logs --tail=60 app >&2
exit 1
"@
    $remoteDeploy = $remoteDeploy -replace "`r`n", "`n"
    $remoteDeploy | & ssh @SshOpts "$RemoteUser@$HostIp" "bash -s"
    if ($LASTEXITCODE -ne 0) { throw "Build hoac khoi chay Docker tren EC2 that bai." }

    # 5. Kiem tra truy cap tu ben ngoai (Public IP)
    Write-Host "[5/5] Kiem tra truy cap cong khai tu Internet..." -ForegroundColor Yellow
    Start-Sleep -Seconds 2
    try {
        $ping = Invoke-RestMethod -Uri "$appUrl/api/ping" -TimeoutSec 10
        Write-Host "==========================================================" -ForegroundColor Green
        Write-Host " TRIEN KHAI AWS THANH CONG!" -ForegroundColor Green
        Write-Host " Web / Hoc sinh / Giao vien : $appUrl" -ForegroundColor Green
        Write-Host " App Desktop (.exe) URL     : http://${HostIp}:4000" -ForegroundColor Green
        Write-Host " Server Ping                : $($ping.status) | v$($ping.version) | $($ping.serverName)" -ForegroundColor Green
        Write-Host "==========================================================" -ForegroundColor Green
    } catch {
        Write-Warning "Container da chay tot tren EC2, nhung chua ping duoc $appUrl/api/ping (kiem tra Security Group cong 80/443 hoac DNS)."
    }
} finally {
    if (Test-Path $TempDir) {
        Remove-Item -Path $TempDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}
