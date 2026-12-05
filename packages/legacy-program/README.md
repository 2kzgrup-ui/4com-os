# Integração do programa anterior

O código do programa anterior não está presente no workspace atual. Este
diretório é o ponto de entrada para integrá-lo ao 4COM OS.

## Como integrar

1. Coloque aqui o código-fonte ou um pacote Debian do programa.
2. Informe o comando de execução e as dependências.
3. Crie um arquivo .desktop em
   build/config/includes.chroot/usr/share/applications/.
4. Adicione as dependências ao arquivo
   build/config/package-lists/4com.list.chroot.
5. Se houver instalação especial, crie um hook em
   build/config/hooks/normal/.

Não copie executáveis desconhecidos para a ISO sem verificar origem, licença e
dependências.
