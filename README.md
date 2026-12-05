# 4COM OS

Distribuição Linux personalizada para recuperar computadores antigos.

Esta primeira entrega implementa a fundação da Fase 1: uma configuração
reprodutível de Debian Live, LXQt + Openbox, identidade visual inicial,
Calamares e ferramentas 4COM mínimas para controle, otimização e atualização.

## Estado atual

- Base: Debian 13 (Trixie), configurável por DEBIAN_SUITE.
- Arquitetura inicial: amd64/64 bits.
- Interface: LXQt com Openbox, sem compositor por padrão.
- Instalador: Calamares incluído na ISO.
- Ferramentas próprias: 4com-control, 4com-optimize, 4com-update.
- Programa anterior: espaço de integração preparado em packages/legacy-program/.

O programa desenvolvido anteriormente não foi encontrado nas pastas disponíveis
nesta sessão. Quando o arquivo-fonte ou caminho for informado, ele deverá ser
empacotado nesse diretório e registrado no README do módulo.

## Gerar a ISO

A geração precisa ser executada em Debian/Ubuntu Linux ou dentro de uma
distribuição Debian no WSL. O ambiente Windows atual possui o WSL, mas não
possui uma distribuição Linux instalada.

Dentro do Debian/WSL:

    cd /mnt/c/Users/creat/Documents/ChatGPT/projeto/4COM-OS
    bash scripts/install-build-deps.sh
    bash scripts/build-iso.sh

O resultado será colocado em dist/4com-os-0.1.0-amd64.iso, acompanhado do
hash SHA-256.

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
5. Baixe o artefato 4com-os-0.1.0-amd64 na página da execução.

Para gerar uma ISO de teste em outra suíte:

    DEBIAN_SUITE=bookworm bash scripts/build-iso.sh

Para limpar o ambiente de compilação antes de construir novamente:

    CLEAN_BUILD=1 bash scripts/build-iso.sh

## Teste local da configuração

No PowerShell, a validação estrutural não exige WSL:

    .\scripts\validate-project.ps1

No Debian/WSL, também é possível validar a configuração do live-build sem
compilar a ISO:

    bash scripts/validate-live-build.sh

## Instalação em computador antigo

1. Grave a ISO em um pendrive com Rufus, balenaEtcher ou ferramenta equivalente.
2. Inicialize o computador pelo pendrive.
3. Teste o modo live antes de instalar.
4. Abra o Calamares no menu de aplicativos e siga as etapas de idioma, teclado,
   usuário, disco e instalação.
5. Remova o pendrive e reinicie quando o instalador solicitar.

Faça backup dos dados antes de selecionar qualquer opção de particionamento.

## Estrutura

    4COM-OS/
    ├── branding/                  identidade visual inicial
    ├── build/                     configuração do Debian Live
    ├── documentation/             decisões e plano técnico da Fase 1
    ├── packages/                  módulos e pacote do programa anterior
    ├── scripts/                   instalação, build e validação
    └── dist/                      ISO final e hash (gerado localmente)
