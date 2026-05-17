Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$ProjetoRaiz = Split-Path -Parent $PSScriptRoot
$DiretorioLogs = Join-Path -Path $ProjetoRaiz -ChildPath 'logs'
$ArquivoLog = Join-Path -Path $DiretorioLogs -ChildPath 'limpar-temp-windows.log'

if (-not (Test-Path -Path $DiretorioLogs)) {
    New-Item -ItemType Directory -Path $DiretorioLogs -Force | Out-Null
}

# Registra a mensagem no arquivo de log e no terminal.
function Escrever-Log {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Mensagem
    )

    $Linha = '{0} - {1}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $Mensagem
    Add-Content -Path $ArquivoLog -Value $Linha
    Write-Host $Mensagem
}

# Remove apenas o conteudo da pasta, preservando o diretorio raiz.
function Limpar-ConteudoDiretorio {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Caminho
    )

    if (-not (Test-Path -Path $Caminho)) {
        Escrever-Log "Caminho nao encontrado: $Caminho"
        return
    }

    Escrever-Log "Limpando: $Caminho"

    try {
        $Itens = Get-ChildItem -Path $Caminho -Force -ErrorAction SilentlyContinue
        foreach ($Item in $Itens) {
            Remove-Item -LiteralPath $Item.FullName -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
    catch {
        Escrever-Log "Erro ao limpar ${Caminho}: $($_.Exception.Message)"
    }
}

Escrever-Log 'Iniciando limpeza de temporarios do Windows...'

# Lista de diretorios temporarios do sistema para limpeza segura.
$CaminhosAlvo = @(
    'C:\Windows\Temp',
    'C:\Windows\Prefetch'
)

foreach ($Caminho in $CaminhosAlvo) {
    Limpar-ConteudoDiretorio -Caminho $Caminho
}

Escrever-Log 'Limpeza finalizada.'
