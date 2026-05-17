Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$ProjetoRaiz = Split-Path -Parent $PSScriptRoot
$DiretorioLogs = Join-Path -Path $ProjetoRaiz -ChildPath 'logs'
$ArquivoLog = Join-Path -Path $DiretorioLogs -ChildPath 'limpeza-completa.log'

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

# Define a ordem de execucao dos scripts principais do toolkit.
$Etapas = @(
    @{
        Nome = '[1/4] Limpando temporarios do Windows'
        Caminho = Join-Path -Path $PSScriptRoot -ChildPath 'limpar-temp-windows.ps1'
    },
    @{
        Nome = '[2/4] Limpando temporarios dos usuarios'
        Caminho = Join-Path -Path $PSScriptRoot -ChildPath 'limpar-temp-usuarios.ps1'
    },
    @{
        Nome = '[3/4] Limpando cache do Windows Update'
        Caminho = Join-Path -Path $PSScriptRoot -ChildPath 'limpar-cache-windows-update.ps1'
    },
    @{
        Nome = '[4/4] Gerando relatorio de disco'
        Caminho = Join-Path -Path $PSScriptRoot -ChildPath 'relatorio-disco.ps1'
    }
)

Escrever-Log '===================================='
Escrever-Log ' Limpeza Windows Ferramentas'
Escrever-Log '===================================='
Escrever-Log ''
Escrever-Log 'Iniciando limpeza completa...'
Escrever-Log ''

foreach ($Etapa in $Etapas) {
    Escrever-Log $Etapa.Nome

    if (-not (Test-Path -Path $Etapa.Caminho)) {
        Escrever-Log "Script nao encontrado: $($Etapa.Caminho)"
        Escrever-Log ''
        continue
    }

    try {
        # Executa cada script isoladamente para permitir continuidade em caso de falha.
        & $Etapa.Caminho
    }
    catch {
        Escrever-Log "Falha ao executar $($Etapa.Caminho): $($_.Exception.Message)"
    }

    Escrever-Log ''
}

Escrever-Log 'Limpeza completa finalizada.'
Escrever-Log "Verifique os logs na pasta: $DiretorioLogs"
