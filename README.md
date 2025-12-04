# Como personalizar o Vim

---

## 1. Configurações Gerais

Essas configurações tornam o Vim mais moderno e amigável:

- **`set nocompatible`**               # desativa modo vi antigo  
- **`syntax on` + `termguicolors`**    # ativa cores reais  
- **`set number relativenumber`**      # números absoluto e relativo  
- **`set mouse=a`**                    # permite usar mouse  
- **`set clipboard=unnamedplus`**      # copia e cola do sistema  
- **`set hidden`**                     # troca de buffers sem salvar  
- **`set showcmd`**                    # mostra comandos incompletos  
- **`set cursorline`**                 # destaca a linha atual  
- **`set wildmenu`**                   # melhora autocompletar de comandos

---

## 2. Indentação

- `set autoindent`  
- `set expandtab`               # usa espaços em vez de TAB  
- `tabstop=4` e `shiftwidth=4`  
- `smartindent`                 # indenta automaticamente

Essas opções garantem um código padronizado e limpo.

---

## 3. Buscas

- `ignorecase`      # ignora maiúsculas/minúsculas  
- `smartcase`       # exceto quando houver letras maiúsculas  
- `incsearch`       # mostra resultados durante a digitação  
- `hlsearch`        # destaca todos os resultados
- `noh`             # remove o highlight da busca

---

## 4. Mapeamentos

### Tecla leader

`let mapleader = '='`

Salvar e sair

    =w          # salvar e sair (modo insert)

    =q          # sair

Navegação entre buffers

    Ctrl + l    # próximo buffer

    Ctrl + h    # buffer anterior

Mover linhas

    Alt + ↑     # move linha para cima

    Alt + ↓     # move linha para baixo

Abrir explorador de arquivos

    Ctrl + m    # NERDTreeToggle


## 5. Plugins (via vim-plug)

### 5.1 Como baixar e usar o vim-plug

Abra o terminal e rode o seguinte comando:
```
curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
```

Abra seu .vimrc e insira:

```
call plug#begin('~/.vim/plugged')

" SEUS PLUGINS
Plug 'tpope/vim-surround'
Plug 'dense-analysis/ale'
" etc...

call plug#end()
```

Abra o vim e rode o seguinte comando:
`:PlugInstall`

### 5.2 Principais plugins

Produtividade

    coc.nvim    # autocompletar avançado

    fzf         # busca rápida de arquivos

    ALE         # linting assíncrono

Edição

    vim-surround    # manipulação fácil de parênteses

    auto-pairs      # fechamento automático

Interface

    vim-airline       # barra de status

    devicons          # ícones

    indentLine        # visualização da indentação

    onedark.vim       # tema estiloso

    vim-bufferline    # barra de abas

Gestão de arquivos

    NERDTree          # explorador lateral

## 6. Aparência (Visual)

    Tema principal: Onedark

    `colorscheme onedark`

    Airline configurado com tema escuro

    Tabline ativa

    Linhas de indentação configuradas

```
let g:indentLine_char = '│'
let g:indentLine_showFirstIndentLevel = 1
```

## 7. Autocompletar com CoC

Mapa de TAB e SHIFT+TAB para navegação no menu de autocomplete:
```
inoremap <silent><expr> <Tab> coc#pum#visible() ? coc#pum#confirm() : "\<Tab>"
inoremap <silent><expr> <S-Tab> coc#pum#visible() ? coc#pum#prev(1) : "\<S-Tab>"
```

## 8. Explorador de Arquivos

Atalho principal:

    Ctrl + m      # Abre/fecha o NERDTree
