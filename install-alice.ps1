# TAISUNエージェント インストーラー（別PC用）
Write-Host "TAISUNエージェントをインストールします..." -ForegroundColor Cyan

Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force

$installDir = "$HOME\taisun_agent"

if (Test-Path $installDir) {
    Write-Host "既存のフォルダが見つかりました。更新します..." -ForegroundColor Yellow
    cd $installDir
    git pull origin main
} else {
    Write-Host "ダウンロード中..." -ForegroundColor Green
    cd $HOME
    git clone https://github.com/pipasol87-maker/glowing-octo-winner.git taisun_agent
    cd $installDir
}

Write-Host "インストール実行中..." -ForegroundColor Green
.\scripts\install.ps1

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " 次にAPIキーを設定してください" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. 以下のURLでAPIキーを取得:" -ForegroundColor White
Write-Host "   https://console.anthropic.com/settings/keys" -ForegroundColor Blue
Write-Host ""
Write-Host "2. .envファイルを開いて設定:" -ForegroundColor White
notepad "$installDir\.env"
