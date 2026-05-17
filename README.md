# limpeza-windows-ferramentas

![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?style=for-the-badge&logo=powershell&logoColor=white)
![Windows](https://img.shields.io/badge/Windows-10%20%7C%2011%20%7C%20Server-0078D6?style=for-the-badge&logo=windows&logoColor=white)
![Licenca MIT](https://img.shields.io/badge/Licenca-MIT-green?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Portf%C3%B3lio-1F6FEB?style=for-the-badge)
![Automacao](https://img.shields.io/badge/Automacao-Windows-orange?style=for-the-badge)

Toolkit em PowerShell para limpeza, manutencao e geracao de relatorios em maquinas Windows.

## Descricao

O projeto **limpeza-windows-ferramentas** e um toolkit em PowerShell criado para automatizar tarefas comuns de limpeza, manutencao preventiva e coleta de informacoes em ambientes Windows. Ele foi pensado para uso local, facil adaptacao em rotinas corporativas e apresentacao profissional em portfolios de infraestrutura, suporte tecnico, administracao de sistemas e DevOps.

## Objetivo

Automatizar tarefas recorrentes de suporte tecnico, infraestrutura e administracao Windows, reduzindo trabalho manual e mantendo um conjunto organizado de scripts reutilizaveis, seguros e bem documentados.

## Funcionalidades

- Limpeza de temporarios do Windows
- Limpeza de temporarios dos usuarios
- Limpeza de cache do Windows Update
- Relatorio de disco
- Remocao de arquivos especificos em perfis de usuarios
- Execucao de limpeza completa
- Geracao de logs

## Tecnologias utilizadas

- Windows
- PowerShell
- Automacao
- Administracao de sistemas

## Estrutura do projeto

```text
limpeza-windows-ferramentas/
├── scripts/
│   ├── limpar-temp-windows.ps1
│   ├── limpar-temp-usuarios.ps1
│   ├── limpar-cache-windows-update.ps1
│   ├── relatorio-disco.ps1
│   ├── remover-arquivo-usuarios.ps1
│   └── limpeza-completa.ps1
├── logs/
│   └── .gitkeep
├── exemplos/
│   └── relatorio-exemplo.txt
├── README.md
├── LICENSE
└── .gitignore
```

## Como usar

Clone o repositorio:

```bash
git clone https://github.com/seu-usuario/limpeza-windows-ferramentas.git
```

Entre na pasta do projeto:

```bash
cd limpeza-windows-ferramentas
```

Execute o PowerShell como administrador.

Para rodar um script individual:

```powershell
.\scripts\limpar-temp-windows.ps1
```

Para executar a limpeza completa:

```powershell
.\scripts\limpeza-completa.ps1
```

## Permissao de execucao

Caso seja necessario liberar a execucao de scripts:

```powershell
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
```

Alternativa para executar sem alterar a politica permanentemente:

```powershell
powershell.exe -ExecutionPolicy Bypass -File .\scripts\limpeza-completa.ps1
```

## Scripts disponiveis

### `limpar-temp-windows.ps1`

Remove conteudo de pastas temporarias do Windows, como `C:\Windows\Temp` e `C:\Windows\Prefetch`, registrando tudo em log.

### `limpar-temp-usuarios.ps1`

Percorre os perfis locais em `C:\Users` e limpa o conteudo de `AppData\Local\Temp` quando a pasta existir.

### `limpar-cache-windows-update.ps1`

Para temporariamente os servicos do Windows Update, limpa `SoftwareDistribution\Download` e inicia os servicos novamente.

### `relatorio-disco.ps1`

Gera um relatorio com tamanho total, espaco livre, espaco usado e percentual de uso das unidades locais.

### `remover-arquivo-usuarios.ps1`

Busca e remove um arquivo especifico de todos os perfis locais com base no parametro `-NomeArquivo`.

### `limpeza-completa.ps1`

Executa os scripts principais do toolkit em sequencia e centraliza o processo de limpeza e relatorio.

## Exemplos de uso

```powershell
.\scripts\relatorio-disco.ps1
```

```powershell
.\scripts\remover-arquivo-usuarios.ps1 -NomeArquivo "wpsupdate.exe"
```

```powershell
.\scripts\limpeza-completa.ps1
```

## Logs

Todos os logs e relatorios gerados pelos scripts ficam na pasta:

```text
logs/
```

## Boas praticas

- Revisar scripts antes de usar em producao.
- Testar em ambiente controlado.
- Executar como administrador.
- Nao remover arquivos sem validar.
- Manter logs de execucao.

## Roadmap

### Versao 1.0

- [x] Estrutura inicial do projeto
- [x] Scripts de limpeza
- [x] Geracao de logs
- [x] Relatorio de disco
- [x] README documentado

### Versao 1.1

- [ ] Menu interativo em PowerShell
- [ ] Exportacao de relatorio em CSV
- [ ] Exportacao de relatorio em HTML
- [ ] Suporte ao parametro `-WhatIf`

### Versao 2.0

- [ ] Execucao remota com PowerShell Remoting
- [ ] Integracao com Winget
- [ ] Agendamento com Task Scheduler
- [ ] Dashboard HTML simples

## Objetivo para portfolio

Este projeto demonstra conhecimentos praticos em:

- PowerShell
- Administracao Windows
- Automacao de tarefas
- Manutencao preventiva
- Organizacao de scripts
- Documentacao tecnica
- Boas praticas de infraestrutura

## Aviso

Use os scripts com cuidado. Antes de executar em ambiente de producao, revise o codigo e teste em ambiente controlado. O autor nao se responsabiliza por perda de dados causada pelo uso incorreto dos scripts.

## Licenca

Este projeto utiliza a licenca MIT.
