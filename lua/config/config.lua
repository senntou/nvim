vim.o.termguicolors = true

-- 文字コード
vim.o.encoding = "utf-8"
vim.o.fileencoding = "utf-8"

-- clipboard
vim.o.clipboard = "unnamedplus"

vim.o.autoindent = true

-- 行番号
vim.o.number = true
vim.o.shiftwidth = 2
vim.o.tabstop = 2
vim.o.softtabstop = 2

-- インデント
vim.o.expandtab = true
vim.o.smartindent = true
-- 標準の markdown ftplugin が sw=4 にする「推奨スタイル」を使わない
vim.g.markdown_recommended_style = 0

-- スクロール
vim.o.scrolloff = 6

-- insert mode の C-f/C-b（カーソル左右移動）で行をまたげるようにする
vim.opt.whichwrap:append("[,]")

-- cppファイルのコメントアウト
-- luaで書き直す
vim.api.nvim_create_autocmd("FileType", {
  pattern = "cpp",
  callback = function()
    vim.bo.commentstring = "// %s"
  end,
})
-- phpファイルのコメントアウト
vim.api.nvim_create_autocmd("FileType", {
  pattern = "php",
  callback = function()
    vim.bo.commentstring = "// %s"
  end,
})


-- xで削除した文字をクリップボードに保存しない
vim.api.nvim_set_keymap("n", "x", '"_x', { noremap = true, silent = true })
