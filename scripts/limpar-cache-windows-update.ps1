Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$ProjetoRaiz = Split-Path -Parent $PSScriptRoot
$DiretorioLogs = Join-Path -Path $ProjetoRaiz -ChildPath 'logs'
$ArquivoLog = Join-Path -Path $DiretorioLogs -ChildPath 'limpar-cache-windows-update.log'
$PastaDownload = 'C:\Windows\SoftwareDistribution\Download'
$Servicos = @('wuauserv', 'bits')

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

try {
    Escrever-Log 'Parando servicos do Windows Update...'

    # Para os servicos necessarios antes de limpar o cache de download.
    foreach ($Servico in $Servicos) {
        try {
            Stop-Service -Name $Servico -Force -ErrorAction Stop
            Escrever-Log "Servico parado: $Servico"
        }
        catch {
            Escrever-Log "Nao foi possivel parar o servico ${Servico}: $($_.Exception.Message)"
        }
    }

    if (Test-Path -Path $PastaDownload) {
        Escrever-Log 'Limpando cache do Windows Update...'
        # Remove apenas o conteudo da pasta de download do Windows Update.
        $Itens = Get-ChildItem -Path $PastaDownload -Force -ErrorAction SilentlyContinue
        foreach ($Item in $Itens) {
            Remove-Item -LiteralPath $Item.FullName -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
    else {
        Escrever-Log "Pasta nao encontrada: $PastaDownload"
    }
}
catch {
    Escrever-Log "Erro durante a limpeza do cache do Windows Update: $($_.Exception.Message)"
}
finally {
    Escrever-Log 'Iniciando servicos novamente...'

    # Tenta restaurar os servicos mesmo se alguma etapa anterior falhar.
    foreach ($Servico in $Servicos) {
        try {
            Start-Service -Name $Servico -ErrorAction Stop
            Escrever-Log "Servico iniciado: $Servico"
        }
        catch {
            Escrever-Log "Nao foi possivel iniciar o servico ${Servico}: $($_.Exception.Message)"
        }
    }

    Escrever-Log 'Processo concluido.'
}
