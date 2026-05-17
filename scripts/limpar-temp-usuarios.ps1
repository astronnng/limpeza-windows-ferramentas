Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$ProjetoRaiz = Split-Path -Parent $PSScriptRoot
$DiretorioLogs = Join-Path -Path $ProjetoRaiz -ChildPath 'logs'
$ArquivoLog = Join-Path -Path $DiretorioLogs -ChildPath 'limpar-temp-usuarios.log'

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

Escrever-Log 'Verificando usuarios locais...'

try {
    # Percorre apenas perfis locais encontrados diretamente em C:\Users.
    $Perfis = Get-ChildItem -Path 'C:\Users' -Directory -ErrorAction Stop
}
catch {
    Escrever-Log "Erro ao listar perfis em C:\Users: $($_.Exception.Message)"
    exit 1
}

foreach ($Perfil in $Perfis) {
    $NomeUsuario = $Perfil.Name
    $CaminhoTemp = Join-Path -Path $Perfil.FullName -ChildPath 'AppData\Local\Temp'

    Escrever-Log "Processando usuario: $NomeUsuario"

    if (-not (Test-Path -Path $CaminhoTemp)) {
        Escrever-Log 'Pasta Temp nao encontrada para este usuario.'
        continue
    }

    Escrever-Log "Limpando: $CaminhoTemp"

    try {
        # Remove o conteudo da pasta Temp sem apagar a pasta principal.
        $Itens = Get-ChildItem -Path $CaminhoTemp -Force -ErrorAction SilentlyContinue
        foreach ($Item in $Itens) {
            Remove-Item -LiteralPath $Item.FullName -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
    catch {
        Escrever-Log "Erro ao limpar temporarios de ${NomeUsuario}: $($_.Exception.Message)"
    }
}

Escrever-Log 'Limpeza concluida.'
