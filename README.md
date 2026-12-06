# 4COM OS

Distribuição Linux personalizada baseada no Linux Mint Cinnamon para recuperar computadores antigos.

Esta primeira entrega implementa a fundação da Fase 1: uma configuração
reprodutível da ISO oficial do Linux Mint, Cinnamon, identidade visual 4COM,
instalador Mint preservado e ferramentas próprias para controle, otimização e atualização.

## Estado atual

- Base: Linux Mint 22.3 Cinnamon, baseada no Ubuntu 24.04 LTS.
- Arquitetura inicial: amd64/64 bits.
- Interface: Cinnamon.
- Instalador: instalador oficial do Linux Mint, com identidade 4COM no atalho.
- Ferramentas próprias: 4com-control, 4com-optimize, 4com-update, adaptadas ao Cinnamon.
- Programa anterior: espaço de integração preparado em packages/legacy-program/.

O programa desenvolvido anteriormente ainda não foi encontrado nas pastas disponíveis
nesta sessão. Quando o código-fonte ou caminho for informado, ele será integrado em
packages/legacy-program/ e registrado no README do módulo.

## Gerar a ISO

O build atual usa um contêiner Ubuntu no GitHub Actions, baixa a ISO oficial do
Mint, verifica o SHA-256, aplica a marca 4COM e recria a ISO inicializável.
Localmente, o script equivalente é scripts/build-mint-iso.sh.

## Gerar pelo GitHub Actions

O arquivo .github/workflows/build-iso.yml permite compilar a ISO em uma
máquina Ubuntu hospedada pelo GitHub, sem instalar Debian ou WSL no Windows.

Crie o repositório usando somente o conteúdo da pasta 4COM-OS como raiz.
Não envie a pasta projeto inteira, pois ela também contém o repositório ECC.

Depois de enviar o projeto para um repositório GitHub:

1. Abra a aba Actions.
2. Selecione Build 4COM OS ISO.
3. Clique em Run workflow.
4. Aguarde a execução terminar.
5. Baixe o artefato 4com-os-mint-cinnamon-0.1.0-amd64 na página da execução.

## Teste local da configuração

No PowerShell, a validação estrutural não exige WSL:

    .\scripts\validate-project.ps1

## Instalação em computador antigo

1. Grave a ISO em um pendrive com Rufus, balenaEtcher ou ferramenta equivalente.
2. Inicialize o computador pelo pendrive.
3. Teste o modo live antes de instalar.
4. Abra o instalador 4COM OS no menu de aplicativos e siga as etapas de idioma, teclado,
   usuário, disco e instalação.
5. Remova o pendrive e reinicie quando o instalador solicitar.

Faça backup dos dados antes de selecionar qualquer opção de particionamento.

## Estrutura

    4COM-OS/
    ├── branding/                  identidade visual inicial
    ├── build/                     arquivos e personalização da imagem
    ├── documentation/             decisões e plano técnico da Fase 1
    ├── packages/                  módulos e pacote do programa anterior
    ├── scripts/                   instalação, build e validação
    └── dist/                      ISO final e hash (gerado localmente)
