Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$ProjetoRaiz = Split-Path -Parent $PSScriptRoot
$DiretorioLogs = Join-Path -Path $ProjetoRaiz -ChildPath 'logs'
$TimestampArquivo = Get-Date -Format 'yyyy-MM-dd-HHmm'
$ArquivoRelatorio = Join-Path -Path $DiretorioLogs -ChildPath ("relatorio-disco-{0}.txt" -f $TimestampArquivo)

if (-not (Test-Path -Path $DiretorioLogs)) {
    New-Item -ItemType Directory -Path $DiretorioLogs -Force | Out-Null
}

# Converte bytes para gigabytes com arredondamento simples para o relatorio.
function Converter-ParaGb {
    param(
        [Parameter(Mandatory = $true)]
        [double]$ValorBytes
    )

    return [math]::Round($ValorBytes / 1GB, 2)
}

try {
    # Coleta apenas discos locais, ignorando unidades de rede.
    $Discos = Get-CimInstance -ClassName Win32_LogicalDisk -Filter 'DriveType = 3' -ErrorAction Stop
}
catch {
    Write-Host "Erro ao coletar informacoes de disco: $($_.Exception.Message)"
    exit 1
}

$LinhasRelatorio = [System.Collections.Generic.List[string]]::new()
$LinhasRelatorio.Add('Relatorio de Disco')
$LinhasRelatorio.Add('Data: {0}' -f (Get-Date -Format 'dd/MM/yyyy HH:mm'))
$LinhasRelatorio.Add('')

foreach ($Disco in $Discos) {
    # Calcula os indicadores principais de uso para cada unidade.
    $TamanhoTotal = Converter-ParaGb -ValorBytes $Disco.Size
    $EspacoLivre = Converter-ParaGb -ValorBytes $Disco.FreeSpace
    $EspacoUsado = [math]::Round($TamanhoTotal - $EspacoLivre, 2)
    $UsoPercentual = if ($Disco.Size -gt 0) {
        [math]::Round((($Disco.Size - $Disco.FreeSpace) / $Disco.Size) * 100, 2)
    }
    else {
        0
    }

    $Bloco = @(
        "Unidade: $($Disco.DeviceID)"
        "Tamanho total: $TamanhoTotal GB"
        "Espaco livre: $EspacoLivre GB"
        "Espaco usado: $EspacoUsado GB"
        "Uso: $UsoPercentual%"
        ''
    )

    foreach ($Linha in $Bloco) {
        $LinhasRelatorio.Add($Linha)
    }
}

$LinhasRelatorio | ForEach-Object { Write-Host $_ }
# Salva o mesmo conteudo exibido no terminal em um arquivo versionado por data e hora.
$LinhasRelatorio | Set-Content -Path $ArquivoRelatorio -Encoding UTF8

Write-Host "Relatorio salvo em: $ArquivoRelatorio"
