param(
    [string]$NomeArquivo
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$ProjetoRaiz = Split-Path -Parent $PSScriptRoot
$DiretorioLogs = Join-Path -Path $ProjetoRaiz -ChildPath 'logs'
$ArquivoLog = Join-Path -Path $DiretorioLogs -ChildPath 'remover-arquivo-usuarios.log'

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

if ([string]::IsNullOrWhiteSpace($NomeArquivo)) {
    Escrever-Log 'Nenhum nome de arquivo foi informado. Use o parametro -NomeArquivo.'
    exit 1
}

Escrever-Log "Arquivo informado: $NomeArquivo"

try {
    $Perfis = Get-ChildItem -Path 'C:\Users' -Directory -ErrorAction Stop
}
catch {
    Escrever-Log "Erro ao listar perfis em C:\Users: $($_.Exception.Message)"
    exit 1
}

foreach ($Perfil in $Perfis) {
    Escrever-Log "Verificando usuario: $($Perfil.Name)"

    try {
        # Procura o nome exato do arquivo dentro do perfil atual.
        $ArquivosEncontrados = Get-ChildItem -Path $Perfil.FullName -Filter $NomeArquivo -File -Recurse -ErrorAction SilentlyContinue

        foreach ($Arquivo in $ArquivosEncontrados) {
            Escrever-Log "Encontrado: $($Arquivo.FullName)"
            Escrever-Log 'Removendo arquivo...'
            Remove-Item -LiteralPath $Arquivo.FullName -Force -ErrorAction SilentlyContinue
        }
    }
    catch {
        Escrever-Log "Erro ao verificar o perfil $($Perfil.Name): $($_.Exception.Message)"
    }
}

Escrever-Log 'Processo finalizado.'
