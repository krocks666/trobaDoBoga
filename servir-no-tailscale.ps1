# HEADSHOT HQ -> Tailscale
# Serve a pasta C:\tmp\cs2-coach na sua tailnet (HTTPS automatico do Tailscale),
# no lugar do antigo ibroowl.
#
# PASSO UNICO ANTES (so na primeira vez / se estiver deslogado):
#   1) Abra o app Tailscale e clique em "Log in"  (ou rode:  & "C:\Program Files\Tailscale\tailscale.exe" up )
#   2) Confirme no navegador.
# Depois e so rodar este script.

$ts = "C:\Program Files\Tailscale\tailscale.exe"

$state = (& $ts status --json 2>$null | ConvertFrom-Json).BackendState
if ($state -ne "Running") {
    Write-Host "Tailscale nao esta logado (estado: $state)." -ForegroundColor Yellow
    Write-Host "Faca o login primeiro:  & `"$ts`" up   (confirme no navegador) e rode de novo." -ForegroundColor Yellow
    exit 1
}

# Remove qualquer serve antigo (ex: ibroowl) e aponta pra esta pasta
& $ts serve reset
& $ts serve --bg "C:\tmp\cs2-coach"

Write-Host ""
Write-Host "Pronto! Config atual:" -ForegroundColor Green
& $ts serve status

$dns = (& $ts status --json 2>$null | ConvertFrom-Json).Self.DNSName.TrimEnd('.')
if ($dns) { Write-Host ""; Write-Host "Acesse de qualquer device da sua tailnet em:  https://$dns/" -ForegroundColor Cyan }
Write-Host "Para parar de servir:  & `"$ts`" serve reset" -ForegroundColor DarkGray
