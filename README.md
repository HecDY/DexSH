<div align="center">

```text
██████╗ ███████╗██╗  ██╗███████╗██╗  ██╗
██╔══██╗██╔════╝╚██╗██╔╝██╔════╝██║  ██║
██║  ██║█████╗   ╚███╔╝ ███████╗███████║
██║  ██║██╔══╝   ██╔██╗ ╚════██║██╔══██║
██████╔╝███████╗██╔╝ ██╗███████║██║  ██║
╚═════╝ ╚══════╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝
```

# DexSH

**Um workspace neon que vive dentro do seu terminal.**

![Shell](https://img.shields.io/badge/shell-bash-00FF78?style=flat-square&labelColor=0A0C0E)
![tmux](https://img.shields.io/badge/panels-tmux-00FFFF?style=flat-square&labelColor=0A0C0E)
![Debian](https://img.shields.io/badge/feito_no-Debian-FF00FF?style=flat-square&labelColor=0A0C0E)
![Status](https://img.shields.io/badge/status-v0.3_TempleOS_Edition-CC9900?style=flat-square&labelColor=0A0C0E)

</div>

> Sem compilar. Sem aplicativo gráfico pesado. Só bash, tmux e scripts
> pequenos que você pode abrir, ler e modificar um por um.

O DexSH transforma um terminal comum numa estação de trabalho com estética
cyberpunk: sequência de boot simulada em baixo nível, logo em ASCII com
gradiente neon e uma grade de painéis vivos ao redor do seu shell. A
inspiração visual vem de interfaces sci-fi como o eDEX-UI, mas aqui tudo é
texto, processo leve e script portátil.

![DexSH em execução, visão geral dos painéis](docs/screenshot-1.png)

## [01] Para que serve

- **Viver no terminal sem tela morta**: telemetria, repos e código fluindo
  ao redor enquanto você trabalha no shell central
- **Monitorar seus projetos**: o painel GIT lista repositórios reais e
  cenográficos descendo em loop, com branch, dirty e último commit
- **Cenário low-level**: o CODE STREAM exibe códigos de kernel, drivers,
  rede e Assembly rolando com destaque de sintaxe
- **Hackear sem medo**: cada painel é um script bash independente em
  `widgets/`, quebrou um, os outros continuam rodando
- **Rodar em qualquer Linux leve**: nada de Electron, nada de build, só
  utilitários de linha de comando

## [02] Os painéis

| Painel | O que mostra | Fonte |
| --- | --- | --- |
| HEADER | Logo, relógio, uptime, load e memória | `widgets/header.sh` |
| SYSTEM | Telemetria, top CPU e rede com ping e tráfego | `widgets/system.sh` |
| GIT | Repositórios reais e cenográficos descendo em loop | `widgets/git-panel.sh` |
| CODE STREAM | Códigos cenográficos com branch e hash inventados | `widgets/code-stream.sh` |
| CLOCK | Relógio digital grande com segundos | `widgets/clock.sh` |
| SHELL | Shell central com prompt neon, git e exit code | `config/prompt.sh` |

O layout atual, pensado pra shell ser o protagonista:

```text
+--------------------------------------------------------------+
| HEADER                                                       |
+--------------+------------------------+----------------------+
| SYSTEM       |                        | CODE STREAM          |
|              |         SHELL          +----------------------+
+--------------|                        | CLOCK                |
| GIT          |                        |                      |
+--------------+------------------------+----------------------+
```

Header com 14% da altura. Abaixo dele, esquerda com 26% da largura (SYSTEM 54%, GIT 46%), shell central com 40% e altura total, e direita com 34% (CODE STREAM 55%, CLOCK 45%).

![DexSH em execução, detalhe do workspace](docs/screenshot-2.png)

## [03] Dependências

| Pacote | Para que serve | Obrigatório |
| --- | --- | --- |
| bash | Roda todos os scripts | Sim, já vem no sistema |
| tmux | Monta e gerencia os painéis | Sim |
| figlet | Logo e letreiros em ASCII | Sim |
| lolcat | Gradiente neon da abertura | Sim |
| bat | Destaque de sintaxe do CODE STREAM | Sim, no Debian o binário é `batcat` |
| git | Leitura dos repositórios locais | Sim |
| tty-clock | Relógio do painel CLOCK | Sim |
| iproute2 + iputils-ping | IP, gateway e ping do bloco NET | Sim |
| fastfetch | Telemetria do painel SYSTEM | Não, sem ele usa `uname`, `free` e `df` |
| python3 | Colorizador HolyC da TempleOS Edition | Sim, na edição |
| less + gzip | Leitura da `Bible.TXT.Z` pelo comando `bible` | Sim, já vem no sistema |
| Nerd Font | Ícones e visual do terminal | Recomendado |

Instalação manual no Debian ou Ubuntu:

```bash
sudo apt update
sudo apt install -y tmux figlet lolcat bat git tty-clock iproute2 iputils-ping
sudo apt install -y fastfetch
```

Se o `fastfetch` não existir no repositório da sua versão, pule a última
linha. O DexSH funciona sem ele.

## [04] Como rodar

```bash
git clone https://github.com/HecDY/DexSH.git dexsh
cd dexsh
chmod +x start.sh install.sh boot/*.sh widgets/*.sh
./install.sh
./start.sh
```

Atalho: `bash rodar` ou `./rodar`, de qualquer pasta.

Trocar o tema: `./tema matrix`. Os quatro temas estão na seção **[06] Temas de cor**.

Dica: maximize o terminal **antes** de rodar o `./start.sh`. A sessão nasce
no tamanho atual da janela, e é isso que mantém as proporções dos painéis.

## [05] Atalhos e comandos

| Ação | Como |
| --- | --- |
| Sair sem matar a sessão | `Ctrl+b`, depois `d` |
| Voltar para a sessão | `tmux -L dexsh attach -t dexsh` |
| Navegar entre painéis | `Ctrl+b` + setas, ou clique com o mouse |
| Matar a sessão | `tmux -L dexsh kill-session -t dexsh` |
| Abrir a Bible.TXT.Z | `F7` ou `Alt+7`, `q` fecha o popup |
| Sortear um versículo no Oracle | `F8` ou `Alt+8`, Enter sorteia outro, `q` fecha |

## [06] Temas de cor

Desde a **v0.2**, o DexSH tem quatro temas de cor. O padrão continua sendo o **neon**, a identidade original.

| Tema | Cara | Relógio |
| --- | --- | --- |
| `neon` | Ciano e magenta, o DexSH clássico | Cinza |
| `matrix` | Verde de terminal | Verde |
| `amber` | Laranja de monitor antigo | Amarelo |
| `crimson` | Vermelho e rosa | Vermelho |

| **Neon** | **Matrix** |
| :---: | :---: |
| ![DexSH no tema neon](docs/tema-neon.png) | ![DexSH no tema matrix](docs/tema-matrix.png) |
| **Amber** | **Crimson** |
| ![DexSH no tema amber](docs/tema-amber.png) | ![DexSH no tema crimson](docs/tema-crimson.png) |

Pra trocar:

    ./tema
    ./tema matrix

Sem argumento, o `./tema` lista os temas com amostra de cor e marca o atual. Com nome, ele grava o `THEME` em `config/settings.sh`. Chamado de fora do DexSH, reinicia sozinho. Chamado de dentro, ele troca e pede pra sair com **Ctrl+b**, **d** e rodar `bash ~/dexsh/rodar`.

Widgets, header, prompt, bordas do tmux, status bar e relógio seguem o tema escolhido. O relógio acompanha porque o `CLOCK_COLOR` vem como `auto` na configuração.

Os labels do fastfetch e o syntax highlight do CODE STREAM mantêm as cores próprias das ferramentas.

## [07] TempleOS Edition

Desde a **v0.3**, o DexSH tem uma edição inteira inspirada no TempleOS: página branca, paleta de 16 cores VGA, azul, vermelho e dourado no lugar do neon. Não é um tema de cor, é outro sistema morando no mesmo repo.

![DexSH na TempleOS Edition, página branca com header dourado](docs/templeos.png)

Pra trocar:

    ./edicao
    ./edicao templeos
    ./edicao padrao

Sem argumento, o `./edicao` lista as edições e marca a atual. Com nome, grava o `EDITION` em `config/settings.sh`. Chamado de fora do DexSH, reinicia sozinho. Chamado de dentro, pede pra sair com **Ctrl+b**, **d** e rodar `bash ~/dexsh/rodar`.

O que muda na edição:

- **Boot seco**: sai a cascata de logs neon, entra `TempleOS V5.03`, `640x480 16 colors` e o carregamento de Adam, Compiler, Kernel e HolyC em preto e azul no branco
- **Header e status**: letreiro `DexSH // Temple` em figlet dourado
- **SYSTEM dourado**: labels, títulos e telemetria em dourado legível no branco
- **Prompt `C:/Home >`**: seu `~` vira `C:/Home`, então `~/dexsh` vira `C:/Home/dexsh`, mantendo segmento git e código de erro quando um comando falha
- **GIT cenográfico puro**: sem repos reais, só o elenco do TempleOS descendo em loop, `Games/CastleFrankenstein`, `Apps/Titanium`, `Kernel/BlkDev`, `Adam/DolDoc`
- **CODE STREAM em HolyC**: arquivos `.HC` dos jogos do TempleOS com colorizador próprio em `editions/templeos/holyc-color.py`
- **Relógio azul**, no espírito da paleta

![Boot seco da TempleOS Edition](docs/templeos-boot.png)

### Bible.TXT.Z

A edição traz a Bíblia King James completa em `editions/templeos/Doc/Bible.TXT.Z`, comprimida de verdade pra o `zcat` ler sem erro. O `install.sh` cria o comando universal `bible` em `~/.local/bin`, então funciona em qualquer terminal, dentro ou fora do DexSH:

    bible
    bible "Jesus wept"
    bible "The LORD is my shepherd"

![Bible.TXT.Z aberta no shell central](docs/templeos-bible.png)

Dentro do DexSH, `F7` ou `Alt+7` abre a Bíblia num popup por cima dos painéis, e `q` fecha voltando pra onde você estava. Sem argumento abre no índice dos livros. Com uma frase, abre já posicionado nela. Por baixo é o `less`, então as teclas são as dele:

| Tecla | Ação |
| --- | --- |
| `j` / `k` ou setas | Desce e sobe uma linha |
| `Espaço` / `b` | Próxima página e página anterior |
| `d` / `u` | Meia página pra frente e pra trás |
| `g` / `G` | Começo e fim do arquivo |
| `/texto` + Enter | Busca, `n` próxima ocorrência, `N` anterior |
| `ma` e `'a` | Marca a posição e volta pra marca |
| `=` | Mostra linha e porcentagem |
| `q` | Sai |

Nome de livro sozinho cai primeiro no índice, aperta `n` pra cair no livro. Título completo funciona melhor, tipo `/The Book of Psalms`. O texto é a King James Version em domínio público, a partir da edição do Project Gutenberg.

E tem o **Oracle**, o easter egg clássico: o comando `oracle` sorteia um versículo inteiro dos 31.102 da Bíblia, e dentro do DexSH o `F8` ou `Alt+8` abre o sorteio num popup, Enter sorteia outro e `q` fecha. É um script de poucos KB que só roda quando chamado, sem painel e sem dependência nova.

![Versículo sorteado no popup branco](docs/templeos-versiculo.png)

### Dependências da edição

Quase tudo é o mesmo do DexSH padrão, com duas trocas: a edição dispensa `lolcat`, porque o boot não tem gradiente, e dispensa `bat`, porque o HolyC tem colorizador próprio. Em compensação pede `python3` pro colorizador e `less` + `gzip` pra Bíblia, que já vêm na base do Debian.

| Pacote | Para que serve na edição | Obrigatório |
| --- | --- | --- |
| bash + tmux | Scripts e painéis | Sim |
| figlet | Letreiro `DexSH // Temple` e logo do boot | Recomendado, sem ele cai pra texto puro |
| git | Segmento git do prompt `C:/Home >` | Sim |
| tty-clock | Relógio azul do painel CLOCK | Sim |
| iproute2 + iputils-ping | Bloco NET do SYSTEM | Sim |
| python3 | Colorizador HolyC do CODE STREAM | Sim |
| less + gzip | Leitura da `Bible.TXT.Z` | Sim, já vem no sistema |
| fastfetch | Telemetria do SYSTEM | Não, sem ele usa `uname`, `free` e `df` |

O `./install.sh` instala o conjunto completo das duas edições e cria o comando `bible`.

## [08] Configuração

Tudo que você provavelmente quer mudar fica em `config/settings.sh`:

| Variável | Significado | Exemplo |
| --- | --- | --- |
| SESSION | Nome da sessão tmux | `dexsh` |
| REPOS_DIR | Pasta onde o painel GIT procura repos reais | `$HOME/Documentos` |
| GITHUB_USER | Rótulo exibido no painel GIT | `seu-usuario` |
| HEADER_TEXT | Texto do letreiro superior | `DexSH` |
| REFRESH_SYSTEM | Segundos entre atualizações do SYSTEM | `12` |
| REFRESH_GIT | Segundos entre atualizações do GIT | `15` |
| CLOCK_COLOR | Cor do relógio, de 0 a 7 ou auto pelo tema | `auto` |
| THEME | Tema de cor: neon, matrix, amber ou crimson | `neon` |
| EDITION | Edição: padrao ou templeos | `padrao` |
| FAKE_GIT | Completa o painel GIT com repos cenográficos | `1` |
| MAX_GIT_REPOS | Total de repos na lista em loop do painel GIT | `23` |
| GIT_SCROLL_DELAY | Segundos por linha da animação do painel GIT | `0.45` |

As cores neon ficam centralizadas em `config/palette.sh`, em RGB, e as
│   ├── prompt.sh       # Prompt neon do shell central
bordas e a barra de status do tmux em `config/tmux.conf`.

## [09] O truque cenográfico

Os códigos que rolam na tela não vêm dos seus repositórios. Eles moram em
`fake-repos/`, uma coleção de projetos inventados como `kernel-neon`,
`vex-driver`, `nullshell`, `orbit-net`, `hexforge` e `ghost-tty`. Na tela,
o DexSH exibe um caminho fictício em `~/Documentos/`, com branch e hash de
commit gerados na hora. O painel GIT usa o mesmo truque: depois dos
seus repositórios reais, ele completa a lista com entradas inventadas de
`config/fake-git.txt`, no mesmo formato visual.

Para alimentar o cenário, basta jogar arquivos `.c`, `.h`, `.asm`, `.s` ou
`.sh` dentro de `fake-repos/`. Criar uma pasta nova lá dentro cria um
"repositório" novo no sorteio, sem tocar em nenhum script.

## [10] Estrutura

```text
dexsh/
├── start.sh            # Orquestrador: boot, intro e montagem do tmux
├── install.sh          # Instala as dependências via apt
├── rodar               # Atalho pra subir o DexSH de qualquer pasta
├── tema                # Troca o tema de cor
├── edicao              # Troca a edição, padrao ou templeos
├── bible               # Abre a Bible.TXT.Z da TempleOS Edition
├── oracle              # Sorteia um versículo da Bible.TXT.Z
├── assets/
│   └── logo.txt        # Moldura ASCII da abertura
├── config/
│   ├── settings.sh     # Suas configurações
│   ├── palette.sh      # Cores neon em RGB
│   ├── fake-git.txt    # Repos cenográficos do painel GIT
│   └── tmux.conf       # Bordas, status bar e mouse
├── lib/
│   └── utils.sh        # Funções compartilhadas pelos widgets
├── boot/
│   ├── kernel-dump.sh  # Cascata de logs falsos de baixo nível
│   └── intro.sh        # Logo em figlet com gradiente
├── widgets/
│   ├── header.sh       # Letreiro, relógio, load e memória
│   ├── system.sh       # Telemetria e top processos
│   ├── git-panel.sh    # Seus repositórios reais
│   ├── code-stream.sh  # O cenário de código
│   └── clock.sh        # Relógio digital tty-clock
├── editions/
│   └── templeos/       # TempleOS Edition: paleta, labels, HolyC e Doc/Bible.TXT.Z
└── fake-repos/         # Projetos inventados do CODE STREAM
```

## [11] Problemas comuns

- **Painéis tortos ou espremidos**: mate a sessão, maximize o terminal e
  rode `./start.sh` de novo
- **"sai do tmux atual primeiro"**: você já está dentro de uma sessão tmux,
  saia com `Ctrl+b`, depois `d`
- **Painel GIT vazio**: seus repos não estão na pasta de `REPOS_DIR`,
  ajuste em `config/settings.sh`
- **SYSTEM sem fastfetch**: ele é opcional, o painel cai para `uname`,
  `free` e `df` automaticamente
- **CLOCK sem tty-clock**: o widget mostra um relógio simples e avisa o
  comando de instalação

### Atalhos de painel

| Tecla | Painel |
| --- | --- |
| F1 | SYSTEM |
| F2 | GIT |
| F3 | SHELL |
| F4 | CODE STREAM |
| F5 | CLOCK |

Alt+1 até Alt+5 faz o mesmo, caso o ambiente capture alguma tecla F.

## [12] Roadmap

- [ ] Painel GIT universal, procurando repos em várias pastas comuns
- [x] Atalhos F1 a F5 pros painéis
- [x] Prompt neon no shell central
- [x] Bloco de rede com ping e tráfego no SYSTEM
- [x] Temas de cor: neon, matrix, amber e crimson
- [x] TempleOS Edition com HolyC e Bible.TXT.Z

---

<div align="center">

` DexSH // low-level shell `

</div>

## [13] Continuação

O DexSH nasceu como cenário e virou workspace de verdade. A v0.1 entrega
boot simulado, layout de três colunas com o shell no centro, telemetria
com rede, painel GIT descendo em loop misturando repositórios reais e
cenográficos, code stream com 18 repositórios inventados, relógio
gigante, prompt neon com branch e exit code, atalhos F1 a F5 e o
atalho `rodar` pra subir tudo com um comando.

Próximas ideias, sem promessa de prazo:

- Temas de cor além do neon atual
- Busca universal de repositórios fora da pasta configurada
- Layout configurável pelo `settings.sh`
- Teste de instalação numa máquina limpa
- Novos lotes temáticos de repositórios cenográficos

Quer contribuir com um repositório fake? Cria uma pasta em
`fake-repos/` com dois arquivos curtos de código, adiciona uma linha
em `config/fake-git.txt` no formato
`nome|branch|dirty|hash|mensagem` e manda o pull request. Se a ideia
for outra, abre uma issue.

Se você abrir o DexSH e ficar olhando os painéis em vez de programar,
ele funcionou.

