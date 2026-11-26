vim.cmd("let g:netrw_liststyle = 3") -- 3段まで出てくるようになった？ フォルダの表示が変わった

local opt = vim.opt

opt.relativenumber = true -- 行の相対的な位置が分かる。移動に便利そう
opt.number = true -- 行の絶対値が分かる

-- tabs & indentation
opt.tabstop = 2 -- 2 spacec for tabs (prettier dafault)
opt.shiftwidth = 2 -- 2spaces for indent width
opt.expandtab = true -- expand tab to spaces 
opt.autoindent = true -- copy indent from current line when starting new one

opt.wrap = false -- 長い行の扱いについて。falseなら折りたたまない。

-- search settings
-- 挙動が理解出来なかったら :h ignorecaseで調べ直すこと
opt.ignorecase = true -- ignore case when searching 
opt.smartcase = true -- if you include mixed case in your search, assumes you want case-sensitive

opt.cursorline = true --現在の行を示す数字が白くなった。

-- turn on termguicolors for tokyonight colorscheme to work
-- (have to user iterm2 or any other true color terminal
opt.termguicolors = true
opt.background = "dark" --colorshcemes that can be light or dark will be made dark
opt.signcolumn = "yes" -- show sign column so that text does't shift

-- backspace 
opt.backspace = "indent,eol,start" -- allow backspace on indent, end of line or insert mode start position

-- split windows
opt.splitright = true -- split vertical window to the right
opt.splitbelow = true -- split horizontal window to the bottom


-- clipboard
-- ヤンクを OSC 52 で端末（Windows Terminal）へ送り、Windows のクリップボードに入れる。
-- WSL でも、SSH でつないだサーバーでも同じ設定で動く（端末が受け取るので、clip.exe や win32yank が要らない）。
-- nvim 0.10 は端末に OSC 52 が使えるかを問い合わせて自動で切り替えるが、Windows Terminal はその問い合わせに答えないので、明示する。
-- 貼り付けは Windows Terminal が OSC 52 の読み取りに答えないので、nvim の中のレジスタから貼る。
-- Windows で写したものは端末の貼り付け（Ctrl+Shift+V か右クリック）で入れる。
local osc52 = require("vim.ui.clipboard.osc52")
local function paste_from_register()
  return { vim.fn.split(vim.fn.getreg(""), "\n"), vim.fn.getregtype("") }
end
vim.g.clipboard = {
  name = "OSC 52",
  copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
  paste = { ["+"] = paste_from_register, ["*"] = paste_from_register },
}
opt.clipboard = "unnamedplus" -- y や d がそのまま Windows のクリップボードに入る。嫌なら消して "+y で写す
