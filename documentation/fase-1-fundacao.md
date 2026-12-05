# Fase 1 — Fundação do 4COM OS

## Decisões técnicas

### Base

O projeto usa Debian 13/Trixie como padrão, com a suíte alterável por
DEBIAN_SUITE. A imagem inicial é amd64; compatibilidade 32 bits fica fora da
primeira ISO porque navegadores e parte do ecossistema atual já não oferecem
suporte consistente a i386.

### Imagem

live-build gera uma ISO híbrida inicializável. A configuração é mantida em
build/auto/config, enquanto listas de pacotes, arquivos incluídos e hooks ficam
em build/config/. Isso permite reconstruir a imagem sem depender de alterações
manuais no chroot.

### Área de trabalho

LXQt fornece a sessão leve e familiar. Openbox é o gerenciador de janelas.
Picom não é iniciado por padrão na Fase 1; os efeitos serão habilitados apenas
depois de medir o impacto em hardware antigo.

### Instalação

Calamares é incluído na ISO para instalação gráfica. A primeira versão deve ser
validada em máquina virtual e em pelo menos um computador físico antes de ser
distribuída.

### Segurança

- Repositórios oficiais Debian são a origem dos pacotes.
- Firmware não-livre é habilitado somente pela área oficial non-free-firmware,
  para melhorar compatibilidade de rede e vídeo.
- Nenhum serviço essencial é desativado automaticamente.
- As ferramentas 4COM exibem ações potencialmente destrutivas e não executam
  desativação automática de serviços.

## Critérios de aceite da Fase 1

- scripts/validate-live-build.sh passa em Debian/WSL.
- lb build gera uma ISO híbrida sem erro.
- A ISO inicializa em modo live.
- LXQt abre com rede e terminal funcionais.
- Calamares abre e permite iniciar a instalação.
- Os comandos 4com-control, 4com-optimize e 4com-update aparecem no menu.
- A ISO possui hash SHA-256.

## Próxima validação necessária

O computador Windows atual ainda não tem uma distribuição WSL instalada.
Instale Debian no WSL ou execute os scripts em uma máquina Debian dedicada;
depois gere e teste a primeira ISO. A integração do programa anterior entra
antes do fechamento da Fase 1 assim que seu código for disponibilizado.
