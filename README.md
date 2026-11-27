<div align="center">

# DNAvolution

Criador educativo de personagens baseado em pares de bases nitrogenadas.

**Godot 4.7** | **Feira de Ciências 2026**

</div>

## Sobre o projeto

![Imagem do jogo](example.png)

O DNAvolution é um jogo criado na engine Godot para mostrar, de forma visual e interativa, como combinações de bases nitrogenadas podem determinar características de um personagem.

Ao iniciar, o jogo gera um personagem aleatório. Em seguida, o jogador pode alterar os pares de DNA e observar a atualização imediata de elementos como cabelo, olhos, pele, boca, roupas e acessórios. Ao final, é possível adicionar um nome e exportar uma ficha para impressão no formato A5.

## Funcionalidades

- Geração aleatória de características do personagem.
- Seleção das bases adenina, timina, citosina e guanina.
- Respeito aos pares complementares: `A–T` e `C–G`.
- Visualização em tempo real das alterações.
- Tela dividida em dois painéis de características.
- Personalização de:
  - Tipo de cabelo;
  - Cor do cabelo;
  - Pele;
  - Olhos;
  - Boca;
  - Corpo e roupa;
  - Pelos faciais;
  - Acessórios.
- Exportação de uma ficha A5 com o personagem e o nome informado.

## Como jogar

1. Abra a tela inicial e clique em **Jogar**.
2. Um personagem é criado automaticamente com combinações aleatórias de DNA.
3. Selecione uma caixa de característica no painel.
4. Escolha uma das quatro bases: **A**, **T**, **C** ou **G**.
5. A base complementar será aplicada automaticamente no par correspondente.
6. Use os controles de painel para alternar entre as duas páginas de características.
7. Digite um nome no campo indicado.
8. Clique em **Exportar** para abrir a ficha pronta para impressão em uma página A5.

## Configuração do DNA

As características são associadas aos pares selecionados pelo jogador. O projeto organiza os dados no [Global.gd](./scripts/global.gd), incluindo:

- Texturas das bases;
- Cores da pele e do cabelo;
- Tipos de cabelo, olhos e boca;
- Roupas e tipos de corpo;
- Pelos faciais e acessórios;
- Valores padrão usados na geração aleatória.

A alteração dos pares é controlada pelos scripts dentro de `scripts/PainelDNA1` e `scripts/PainelDNA2`. O personagem é montado por camadas em `scripts/personagem.gd`.

## Requisitos

- [Godot Engine 4.7](https://godotengine.org/download/)
- Sistema operacional compatível com o projeto
- Navegador ou aplicativo capaz de abrir a ficha HTML gerada

O projeto utiliza recursos configurados para **GL Compatibility** e possui uma resolução padrão de `1366 x 720`.

## Executando o projeto

### Pelo Godot

1. Instale o Godot 4.7.
2. Faça o clone ou o download deste repositório.
3. Abra o Godot Engine.
4. Selecione **Importar** e abra o arquivo `project.godot`.
5. Execute o projeto com o botão **Play** ou pela tecla `F6`.

### Pela linha de comando

No diretório do projeto, execute:

```powershell
godot --editor --path .
```

Para abrir diretamente a cena principal configurada no projeto:

```powershell
godot --path .
```

Se o executável do Godot estiver registrado com outro nome no sistema, substitua `godot` pelo comando correspondente.

## Exportação do jogo

O arquivo `export_presets.cfg` inclui configuração para Windows Desktop e Web.

Para gerar uma versão distribuível:

1. Abra o projeto no Godot.
2. Acesse **Projeto > Exportar**.
3. Selecione o preset desejado.
4. Instale o template de exportação correspondente, caso solicitado.
5. Clique em **Exportar Projeto**.

A configuração atual do preset para Windows utiliza uma arquitetura `x86_64` e gera o arquivo `DNAvolution.exe` em uma pasta anterior à raiz do projeto.

## Estrutura principal

```text
assets/
  Elementos Personagem/   Sprites das partes do personagem
  Tela Inicial/           Interface da tela inicial
  Tela do Jogo/           Interface e controles do criador
  ui/                     Fontes e elementos adicionais
scenes/
  main_menu.tscn          Cena inicial
  main_game.tscn          Cena do criador
  personagem.tscn         Composição visual do personagem
  painel_dna1.tscn        Painel de características 1
  painel_dna2.tscn        Painel de características 2
scripts/
  global.gd               Dados globais e mapeamento das características
  main_menu.gd            Geração inicial do personagem
  main_game.gd            Interface, bases e exportação A5
  personagem.gd           Atualização das partes visuais
  PainelDNA1/             Controle das características do primeiro painel
  PainelDNA2/             Controle das características do segundo painel
project.godot             Configuração principal do projeto
export_presets.cfg        Perfis de exportação
template.png              Modelo visual da ficha A5
```

## Tecnologias

- Godot Engine
- GDScript
- Recursos 2D e sprites
- HTML e CSS gerados em tempo de execução para impressão
