[TOC]

## Vim是纯文本编辑器
>
 Vim正式名称是Vi IMproved。是一个与Unix编辑器vi兼容并在此基础上增强的纯文本编辑器。
> 
> 它主要运行在终端里，支持几乎所有平台。 Vim编辑时，几乎所有操作都靠键盘完成。

**用vim的原因** 
1. **专注沉浸**。在编辑的过程中，手和眼睛不用从键盘下来去找鼠标、再用光标移动或者点击、最后再回到键盘。中间打断专注次数大幅减少，使人专注在编辑的内容里面。是一个能让人沉浸其中的编辑器。
2. **快速高效**。在熟练了vim的操作后，各种组合能大幅提高编辑效率。
3. **对接大模型**。用neovim编辑markdown文档, markdown文档是大模型理解的最好的一种格式。


## Vim核心概念
### 事件循环
vim是单线程、事件驱动的编辑器。它的主线程卡在一个循环里：等待事件->处理事件->等待事件->...
```python
# 伪代码
while not quit_flag:
    # 等待输入：键盘、鼠标、剪贴板、信号
    # 获得事件，分发处理
    #    - 如果是按键，交给按键映射、宏、命令解析、模式逻辑处理
    #    - 如果是定时器、信号，则执行对应的回调。
    # 刷新屏幕(redraw)
    # 回到循坏开头继续等待
```

### Mode模式
> vim是一个多模态编辑器。
>
> [有normal、insert、command、visual等主要模态。](有normal、insert、command、visual等主要模态。.md)

**vim内部有一个全局的时间循环，主要做循环读取按键, 确定模态，根据当前模态解析按键，执行动作，修改缓冲区和视图。**

#### normal-普通模式
> vim进入文件后的默认模式是普通模式。从普通模式是进入其他模式的起点。**其他模式的起点必须是普通模式**。

在普通模式下,可以查看文件，同时也可以对文件就行operator-pending的操作。

`<ctrl-o>` 光标会退到上一个位置 
`<ctrl-i>` 光标前进到下一个位置 

#### insert-插入模式
键入i a A o O进入插入模式。


#### command-命令模式
键入:进入命令模式，后面接命令，再回车触发执行。
`:10,100y` 复制10-100行
`:10,100d` 删除10-100行
`:<C+f>` 查看历史跑过的命令
`:verbose nmap <CR>` 查看当前buf中<CR>被映射成什么功能了
`:echo &filetype` 查看当前buf文件类型


#### visual-可视化模式
#### operator-pending-操作等待模式

### Buffer缓冲区
> Buffer是内存中存放文件的容器，一个Buffer中可以存放多个文件。

`:e main.c` 该命令可以打开main.c文件

`:sp main.c` 该命令可以分屏(上下切成两个窗口)并打开main.c文件

`:ls` 该命令可以查看buffer中的文件列表,可以看到文件编号和文件名。

`:b n` 该命令可以打开编号为n的文件。

`:b ma.md` 该命令可以打开名为ma.md的文件。

`Ctr-^` 该按键组合在buffer中只有两个文件的时候进行方便的切换。

### Window
> 窗口用来展示buffer。

`:sp name.txt` 横切成左右两个窗口并打开name.txt文件

`:vsp name.txt` 竖切成左右两个窗口并打开name.txt文件

`<ctrl-w>方向键` 根据方向键切换窗口

`<ctrl-w>c` 关闭当前窗口

`<ctrl-w>o` 除了当前窗口，关闭其他窗口

### Tabpage
### operator+motion/text-object+范围(vim高效的灵魂)
命令可以自由组合，完成复制、粘贴、剪切、移动、删除等操作。

d4l  -->  剪切操作 向右执行4次

y4l  -->  复制操作 向右执行4次

c4l  -->  删除并插入操作 向右执行4次
常见operator
| Operator | 效果 | 例子 |
|---|---|---|
| `d` | 删除 | `dw` 删除一个单词 |
| `y` | 复制 | `yy` 复制一行 |
| `c` | 修改 | `cw` 修改一个单词 |
| `~` | 切换大小写 | `~~` 切换当前行大小写 |
| `g~` | 反转大小写 | `g~w` 反转一个单词大小写 |
| `gu` | 转小写 | `guw` 一个单词转小写 |
| `gU` | 转大写 | `gUw` 一个单词转大写 |
| `>` | 右缩进 | `>>` 缩进当前行 |
| `<` | 左缩进 | `<<` 取消缩进 |
| `=` | 自动缩进 | `gg=G` 全文格式化 |
| `zf` | 创建折叠 | `zfap` 折叠当前段落 |

字符级的移动
| Motion | 效果 |
|---|---|
| `h` / `j` / `k` / `l` | 左 / 下 / 上 / 右 |

单词级的移动
| Motion | 效果 |
|---|---|
| `w` | 跳到下一个单词开头 |
| `b` | 跳到上一个单词开头 |
| `e` | 跳到当前单词结尾 |
| `W` / `B` / `E` | 同上，但以空格为分隔（忽略标点） |

行内的移动
| Motion | 效果 |
|---|---|
| `0` | 行首 |
| `^` | 行首第一个非空字符 |
| `$` | 行尾 |
| `f{char}` | 跳到右侧下一个指定字符 |
| `t{char}` | 跳到右侧指定字符之前 |
| `F{char}` / `T{char}` | 同上，但向左 |

行间的移动
| Motion    | 效果            |
|-----------|-----------------|
| `gg`      | 文件首行        |
| `G`       | 文件末行        |
| `nG`      | 第 n 行         |
| `{` / `}` | 上一段 / 下一段 |
| `%`       | 跳到匹配的括号  |
| `nj`      | 向下移动n行     |
| `nk`      | 向上移动n行     |

搜索移动
| Motion | 效果 |
|---|---|
| `/pattern` | 向下搜索 |
| `?pattern` | 向上搜索 |
| `n` / `N` | 重复搜索 |

组合公式:
> [count] + operator + [count] + motion

| command | 效果                                   |
| ---     | ---                                    |
| `d1G`   | 剪切第1行到当前行                      |
| `dG`    | 剪切当前行道最后一行                   |
| `d$`    | 剪切当前光标到行尾                     |
| `d0`    | 剪切当前逛遍到行首                     |
| `c1G`   | 剪切第1行到当前行，并进入到插入模式    |
| `cG`    | 剪切当前行到最后一行，并进入到插入模式 |

### Register
### Mapping
### Autocmd
> 当满足某个事件时(打开某类文件、进入buffer)，自动执行命令

当打开md类型的文件时执行映射设定。

`autcmd FileType markdown nmap <leader>m <Plug>MarkdownPreview` 
### Options
> vim行为、显示等控制开关

`set number` " 设定行号
`set hlsearch` " 设定搜索结果高亮
### Variable
> vimscript的变量。用let设定，设定的变量分作用域，g:全局、b:缓冲区、w:窗口

`let g:mkdp_auto_start=1` " 设定md文件打开后立刻执行markdown-preview插件展示md文件

### Script/Vimscript
### Plugin
> 各路vim爱好者，针对vim\nvim的痛点，开发插件，增强vim\nvim的功能。

首先是统一插件的管理器，这种管理器本身也是一种插件。主要完成插件的加载、安装、更新、卸载等任务。对比vim-plug和lazy.nvim两款插件管理器。
|对比项|vim-plug|lazy.nvim|
|--|--|--|
|支持编辑器|vim、neovim|只支持neovim(0.8+)|
|开发语言|vimscript|lua|
|懒加载|支持，但需要手动写on/for，默认全部加载|自动化懒加载。keys\cmd\ft\event插件只在触发时加载，启动速度快很多|
|懒加载管理|无自动依赖解析，插件加载顺序自己控制|自动识别依赖、保证加载先后顺序|
|版本锁定|有快照功能，但不方便|自带lazy-lock.json锁定每个插件版本，换机器可以复现一模一样的|
|管理UI|没有内置面板，只有简单命令行输出|:lazy打开可视化面板。看更新、回滚、查看启动消耗、性能分析|
|配置写法|vimscript语法，单文件|Lua语法，声明式结构。支持分成多个lua文件|
|自动安装|不会自动不缺失插件，必须手动:PlugInstall|打开nvim自动检测缺失插件，可以设置自动安装|
|适合场景|同时用vim和neovim、插件少|只用neovim、插件多|

> 总结：
>
> vim-plug：老牌、稳定、简单。它是一个单文件脚本，设计理念就是 “只管下载、更新、删除插件”，懒加载属于附加能力，不是强项。

> lazy.nvim：现代 Neovim 专用，能力更强。它不只是下载工具，**同时管理插件加载时机、依赖、性能、版本锁定**。

其他功能插件一般都可以通过对vim-plug和lazy.vim配置，来加载。以下，记录一些使用过的插件(我使用的是lazy.nvim)
| 插件名称         | 主要功能                                                                         | 使用体验                                                                        |
|------------------|----------------------------------------------------------------------------------|---------------------------------------------------------------------------------|
| vim-startfy      | nvim启动后的首页,可以列出最近打开的文件，可根据首页文件列表按编码快捷进入文件    | 整体页面比较简单，最近打开的文件再进入会比较方便，但没有对vimwiki笔记的快捷入口 |
| vimwiki          | 快速创建wiki笔记本，快速的进入笔记本，快速创建目录与文件的连接，能快速形成知识网 | 形成知识网络比较好用的一款插件                                                  |
| markdown-preview | 在用nvim标记md文件时，可以实时在浏览器网页上看到md文件渲染的效果                 | 能实时看到笔记效果                                                              |
| mini.nvim        | nvim编辑器的套件，包含首页功能、括号对功能、基础git功能等等                      | 待更新                                                                          |
| telescope        | 在vimwiki笔记范围内进行搜索(可跨md文件搜索)                                      | 待更新                                                                          |
| catppuccin.nvim  | neovim的主题颜色                                                                 | neovim默认主题的行号颜色太淡了，catppuccin中可以将行号的亮度调整和正文一样亮    |

:Lazy reload render-markdown.nvim 在nvim中重新加载某个插件的命令
### Search
> 在文件内容中搜索关键字符，在当前行中搜索关键字符

`/apple<cr>` 向下查找 apple 关键词 

`n` 跳到下一个 apple 关键词

`N` 跳到上一个 apple 关键词

`?apple<cr>` 搜索光标前 apple 关键词

`Fa` 搜索当前行中光标左边最近的一个a

`fa` 搜索当前行中光标右边最近的一个a

`:nohl` 不高亮(搜索时关键词默认为高亮)


### macro
> vim的宏(macro)就是把一连串按键动作录下来，在批量重复操作。常用于批量操作(批量添加链接、批量添加-、批量格式化)

基础语法：
" 创建宏 使用宏

`qa` q=启动录制 a=存到寄存器a中 底部状态栏显示recoding @a代表正在录制

`q`  再按q=停止录制

" 使用宏

`@a` 执行1次录制的操作

`3@a` 执行3次录制的操作

`@@` 执行上一次的操作(该命令必须register被引用过一次才能正常使用。即必须`3@a`执行完成后，证明register被调用过一次，才能用`@@` )

" 查看宏

`:reg a` 查看寄存器a

" 修改宏

`:let @a="I-<Esc>j"` 直接复制，把按键序列写进寄存器中

## vim基本操作(高频)

|模式切换|操作|映射|
|--|--|--|
|从普通模式进入到插入模式|i、a、o、O||
|从插入模式进入到普通模式|Esc||
|从普通模式进入到命令模式|:、/、?||
|从命令模式进入到普通模式|Esc||
|从普通模式进入visual模式|v|
|从visual模式进入到普通模式|Esc|
- [ ] visual模式下的操作，比较欠缺

|文件保存退出|操作|映射|
|--|--|--|
|保存|:w||
|退出|:q||
|强制退出不保存|:q!||
|保存并退出|:wq|zz|

|复制粘贴删除行|操作|映射|
|--|--|--|
|复制一行|yy|
|复制5行|5yy|
|粘贴到下一行|p|
|粘贴到上一行|P|
|删除当前行|dd|
|删除当5行|5dd|
|复制全部内容到系统剪贴板|ggVG"+y、:%y+(vim要支持clipboard, 查看命令：vim --version | grep clipboard)|

|翻页|操作|映射|
|--|--|--|
|向下翻一页|Ctrl + f|
|向上翻一页|Ctrl + b|
|向下翻半页|Ctrl + d|
|向下翻半页|Ctrl + u|
|跳到指定行|行号G、行号gg|
|向对的当前行条n行|:行号<回车>|
|跳到首行|gg、:1|
|跳到末行|G、:$|

|搜索|操作|映射|
|--|--|--|
|向下搜索关键词|/关键词(按n找下一个，N找上一个)|
|向上搜索关键词|?关键词(按n找下一个，N找上一个)|

|行操作|操作|映射|
|--|--|--|
|跳到当前行的绝对开头|0|
|跳到当前行的第一个非空白字符|^|<|
|跳到当前行的最后一个字符|$|>|
|回到上次光标位置-往前|Ctrl+o|
|回答上次光标位置-往后|Ctrl+i|
|在本行里面搜索在光标左边的字符x|Fx|
|在本行里面搜索在光标右边的字符x|fx|

## 关键词解释
1. **< silent>**
```
" 当运行<leader>wi时，vim底部状态栏会闪过:VimwikiIndex。
nnoremap <leader>wi :VimwikiIndex<CR>
```
```
" 当运行<leader>wi时，vim底部状态栏什么都不显示，安静执行，界面干净。
nnoremap <silent> <leader>wi :VimwikiIndex<CR>
```
2. **autocmd FileType markdown inoremap ,b **** <Esc>F*hi**
> autocmd 自动命令。即当触发某个事件时，自动执行后面的命令。
>
> 命令格式：autocmd 事件 执行命令
>
> 事件: FileType markdown 检测到当前文件类型时markdown类型
>
> 执行命令：inoremap ,b **** <Esc>F*hi 即当按,b时，实际输出**** 并将光标停在四个*中间且进入插入模式。
>
> **该命令只在markdown文件的插入模式下，快捷键映射命令才生效。py、TXT、c等等文件，快捷键映射不生效。**

## 插件
### vim-plug 插件
> vim-plug本身是插件。它的主要功能是管理vim的插件(插件的下载、安装、更新、卸载)

用vim-plugin方式安装其他插件：
1. 在.vimrc文件中Plugin中添加要安装的插件
2. 在命令行中运行PluginInstall
### markdown-preview 插件
> markdown-preview主要功能是展示渲染后的markdown文件
当用vim打开md文件时，就立即启动浏览器渲染并用浏览器页面展示md。
let g:mkdp_auto_start = 1
let g:mkdp_auto_close = 1 " 当关闭markdown文件，vim的缓冲从markdown的缓冲变成了其他的缓冲，就自动关闭已经打开的md页面
### NERDTree 插件
```
nnoremap <leader>n :NERDTreeFind<cr>   " 打开目录树，并定位到找到当前编辑的文件
nnoremap <leader>t :NERDTreeToggle<cr> " 打开目录树 或者 关闭目录树
```
## vimrc个性化设置
1. 加载自定一的关于markdown的快捷键
```
source ~/.vim/snippits.vim 
```
```
" 文件~/.vim/snippits.vim中的内容:
" set keys for markdown file
autocmd Filetype markdown inoremap ,f <Esc>/<++><CR>:nohlsearch<CR>c4l
autocmd Filetype markdown inoremap ,n ---<Enter><Enter>
autocmd Filetype markdown inoremap ,b **** <++><Esc>F*hi
autocmd Filetype markdown inoremap ,i ** <++><Esc>F*i
autocmd Filetype markdown inoremap ,d `` <++><Esc>F`i
autocmd Filetype markdown inoremap ,C ```python<Enter><++><Enter>```<Enter><Enter><++><Esc>4kA
autocmd Filetype markdown inoremap ,c ```<Enter><++><Enter>```<Enter><Enter><++><Esc>4kA
autocmd Filetype markdown inoremap ,h ====<Space><++><Esc>F=hi
autocmd Filetype markdown inoremap ,p ![](<++>) <++><Esc>F[a
autocmd Filetype markdown inoremap ,a [](<++>) <++><Esc>F[a
autocmd Filetype markdown inoremap ,1 #<Space><Enter><++><Esc>kA
autocmd Filetype markdown inoremap ,2 ##<Space><Enter><++><Esc>kA
autocmd Filetype markdown inoremap ,3 ###<Space><Enter><++><Esc>kA
autocmd Filetype markdown inoremap ,4 ####<Space><Enter><++><Esc>kA
autocmd Filetype markdown inoremap ,l --------<Enter>

```
2. 设置打开md浏览模式的快捷键
```
" set keys to start and stop Preview page
autocmd FileType markdown nmap <leader>m <Plug>MarkdownPreview
autocmd FileType markdown imap <leader>m <Plug>MarkdownPreview
```
3. 设置markdown-preview插件的variables
```
"set to 1, nvim will open the preview window after enter from collections import defaultdictering the markdown bugger. default 0, 
let g:mkdp_auto_start = 1

```





### 设置命令(set)
> 作用：用来打开、关闭和调整Vim的内置行为，控制编辑器怎么显示、怎么输入、怎么搜索、怎么处理文件。
> set option       " 打开（启用）这个选项
> set nooption     " 关闭这个选项
> set option=value " 给选项赋值（不是开关类）


##### 高频设置:
> set encoding=utf-8  " 
> set number          " 开启行号
>
> set relativenumber  " 相对行号（方便 j/k 跳转）
>
> set cursorline      " 高亮当前行
>
> set wrap            " 长文本自动折行（写markdown很有用）
>
> set nowrap          " 不折行，一行横向滚动（看代码）
> 
> set list            " 显示空白字符：制表符、空格、换行标记

### 映射命令(map)
> 作用：自定义的快捷键映射到操作、映射到命令
>
> 命令的格式：模式("n","i","v","c","t","o") + 是否递归("nore" or "") + "map"。比如普通模式下的非递归映射命令nnoremap, 插入模式下的递归映射命令imap
> 
> 重点：2个概念(递归、非递归)、6个模式(普通模式normal、插入模式insert、可视模式visual、命令行模式command、终端模式terminal、操作符模式operator-pending)

#### 递归、非递归
命令中带"nore"的，代表不递归; 命令中不带"nore"的，代表递归。  
```
nmap j gj
nmap gj <Down>
```
按j先触发gj 然后会触发<Down>，连锁递归

```
nnoremap j gj
nnoremap gj <Down>
```
按j只会触发gj，不会再触发<Down>。

`在日常自定义快捷键时，一律优先使用非递归命令，避开设置递归命令，反之模型奇妙的冲突。`

#### 模式
|模式|递归|非递归|
|--|--|--|
|insert|imap|inoremap|
|command|cmap|cnoremap|
|normall|nmap|nnoremap|
|visual|vmap|vnoremap|
|normal+visual|map|noremap|


实例：
```
nnoremap u k
nnoremap n j
nnoremap e h
nnoremap i l
inoremap jk <Esc>  
```

#### 查看当前映射
```
:map " 查看所有递归映射
:nmap "查看普通模式下的映射
:imap "查看插入模式下的映射
:vnoremap "查看可视模式下非递归映射
```

## 问题收集
#### 1. nvim分屏操作的同时，如何设置新窗口打开startify首页。

**背景**: 我将`<leader>SS`按键映射成为了`:Startify<cr>`，这样可以在nvim打开任何文件时，快速进入startify首页。
```lua
  -- startify.lua文件中按键映射相关设置。
  keys = {
    -- 随时快捷键调出startify首页
    { "<leader>ss", "<cmd>Startify<CR>", desc = "Open Startify" },
  }
```
基于此，我想每次在nvim中打开新的窗口的时候, 新窗口都直接打开startify首页(nvim在当前页想要打开新的窗口，新窗口默认会打开的“当前页”)。

**解决方案**: 设置了以下的按键映射。
```lua
map("n", "<leader>sl", ":set splitright<cr>:vsp<cr>:<leader>ss", {desc="split window, go to right, open startify", silent=false})
```
**方案结果**: 以上设置保存后，在按`<leader>sl`后，其实就变成执行完`:set splitright<cr>:vsp<cr>:`后，再往按键队列中塞进几个普通的字符`<leader>ss`而已，这里的`<leader>ss`没有映射成`:Startify<cr>` ，所以没有达到打开startify首页的效果。

**原因分析**: `vim.keymap.set` 默认是 非递归映射，所以执行到`<leader>ss`时并不会递归触发 `:Startify<cr>`.

**修改方案**: 不再使用`<leader>ss`，而是用`:Startify<cr>`替代。效果达成。
```lua
map("n", "<leader>sl", ":set splitright<cr>:vsp<cr>:Startify<cr>", {desc="split window, go to right", silent=false})
map("n", "<leader>sh", ":set nosplitright<cr>:vsp<cr>:Startify<cr>", {desc="split window, stay at left"})
map("n", "<leader>sj", ":set splitbelow<cr>:sp<cr>:Startify<cr>", {desc="split window, go to down"})
map("n", "<leader>sk", ":set nosplitbelow<cr>:sp<cr>:Startify<cr>", {desc="split window, stay at top"})
```

#### 2. 使用render-markdown.nvim渲染markdown文件, vimwiki进入README.md文件后没有渲染效果。
**背景**: 在已经安装并使用vimwiki插件后，想安装render-markdown插件来渲染markdown文件，达到边使用vimwiki编辑markdown文件，边被render-markdown渲染的效果。
**问题**: 当用nvim直接打开README.md时，`:echo &filetype`返回markdown, render-markdown渲染成功，<cr>键不做任何跳转。当用vimwiki快捷键`<leader>wi`vimwiki首页README.md时，`:echo &filetype`返回的是vimwiki，render-markdown不渲染，<cr>键为vimwiki默认跳转链接的功能。即render-markdownz在用vimwiki快捷键打开`<leader>wi`vimwiki首页README.md时，不生效。

**诉求**: 如何在vimwiki快捷键打开笔记后，虽然`:echo &filetype`返回的是vimwiki，render-markdown依然渲染，并且<cr>键为vimwiki默认跳转链接的功能。
**解决方案**: 
1. render-markdown渲染的文件类型 新增vimwiki这种类型。
2. render-markdown在vimwiki文件类型时会调用treesitter解析器解析文件。
3. render-markdown的按键映射关掉，让出<cr>键给vimwiki。
```lua
-- render-markdown.lua
return {
  'MeanderingProgrammer/render-markdown.nvim',
  ft = { "markdown", "vimwiki" },
  dependencies = {
    'nvim-treesitter/nvim-treesitter',
    'nvim-mini/mini.nvim'
  },
  opts = {
    keymaps = {
      follow = {},  -- disable built-in follow mapping, release <CR> to vimwiki
    }
  },
  config = function(_, opts)
    local rm = require('render-markdown')
    rm.setup(opts)
    -- register vimwiki filetype to use markdown treesitter parser
    vim.treesitter.language.register('markdown', 'vimwiki')

    vim.api.nvim_create_autocmd('BufEnter', {
      pattern = {'markdown', 'vimwiki'},  -- add vimwiki into pattern
      callback = function()
        vim.opt_local.conceallevel = 2
        rm.buf_enable()
      end,
    })
  end
}
```
#### markdown-preview.nvim 设置过enabled=false之后保存过一段时间，后删除的~/.config/nvim/lua/plugins/markdown-preview.lua, 并运行了`:Lazy clean`后删除插件。当再次安装markdown-preview插件时，同要的markdown-preview.lua内容，不再生效。
**背景**: 安装markdown-preview, 修改markdown-preview.lua的enbled参数，卸载markdown-preview,再重新装回markdown-preview。
**问题**: 重新装回markdownn-preview后(markdown-preview.lua和卸载前内容一模一样), markdown-preview不再生效。
**原因分析**: 卸载markdown-preview之前，我将markdown-preview.lua中设置的enabled=false,即告诉Lazy不再加载了, 这个设置写入了~/.local/share/nvim/lazy/markdown-preview中。而卸载的时候，只是删除了~/.config/nvim/lua/plugins/markdown-preview.lua文件，并运行了`:Lazy clean`完成注销。再重新安装markdown-preview插件的时候，虽然用的同样的markdown-preview.lua文件(当时未设置enabled参数),但是enbaled=false这个参数在~/.local/share/nvim/lazy/markdown-preview中没有更正过来。导致安装markdown-preview插件后，markdown-preview拆件不生效。
**解决方案**:
先清理环境:
1. 删除~/.local/share/nvim/lazy/markdown-preview。
2. 删除~/.config/nvim/lua/plugins/markdown-preview.lua
3. 运行`:Lazy clean` 
再安装markdown-prevew
4. 重新添加~/.config/nvim/lua/plugins/markdown-preview.lua(enabled参数不需要设置，即为默认值true)
5. 运行`:Lazy install` 
最后验证效果，打开md文件，按键`<leader>m`看是否有md页面弹出。
```lua
   -- install with yarn or npm
return{
     "iamcco/markdown-preview.nvim",
     cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
     ft = { "markdown" },
     build = "cd app && yarn install",
     init = function()
       vim.g.mkdp_filetypes = { "markdown" }
       vim.g.mkdp_auto_start = 0 -- 1 nvim auto open preview window
       vim.g.mkdp_auto_close = 1 -- 1 nvim auto close prewiew window
     end,
     keys = {
      { "<leader>m", "<cmd>MarkdownPreviewToggle<cr>", desc = "markdown preview" },
     }
}
```

#### 用宏录制给多行新增序列，且序列从1开始增
```
加法运算，符号：+，如：$x+y=z$
减法运算，符号：-，如：$x−y=z$
加减运算，符号：\pm，如：$x \pm y=z$
减甲运算，符号：\mp，如：$x \mp y=z$
乘法运算，符号：\times，如：$x \times y=z$
点乘运算，符号：\cdot，如：$x \cdot y=z$
```

**完整操作步骤**
1. 光标放到第一行行首
2. `I` 移动到行首并进入插入模式，输入 `1. `，然后回到普通模式。第一行现在：`1. 加法运算……`
3. 按0光标移动到数字 `1` 这个字符上面
4. 输入 `qa`，开始录制宏到寄存器 `a`（状态栏显示 recording）
   - `0`：跳到本行开头
   - `yw`：复制 `1`（这里依赖：`1. ` 里数字是单独一个单词）
   - `j`：下移一行
   - `P`：粘贴到行首，得到 `1`
   - `Ctrl+a`：数字`1`将自增为`2`
   - `a. `：追加输入 `. `
   - 回到普通模式，光标停在新数字上，为下一轮准备
5. 输入 `q`，停止录制
6. 还剩 4 行，输入 `4@a` 回放

```
1. 加法运算，符号：+，如：$x+y=z$
2. 减法运算，符号：-，如：$x−y=z$
3. 加减运算，符号：\pm，如：$x \pm y=z$
4. 减甲运算，符号：\mp，如：$x \mp y=z$
5. 乘法运算，符号：\times，如：$x \times y=z$
6. 点乘运算，符号：\cdot，如：$x \cdot y=z$
```
