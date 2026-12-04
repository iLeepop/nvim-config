vim.g.mapleader = " "

local km = vim.keymap

--- ----- 插入模式
km.set("i", "jk", "<ESC>")

--- ----- 视觉模式
-- 单行或多行移动
km.set("v", "J", ":m '>+1<CR>gv=gv")
km.set("v", "K", ":m '<-2<CR>gv=gv")

--- ----- 正常模式
-- 窗口
km.set("n", "<leader>sv", "<C-w>v") -- 水平新增窗口
km.set("n", "<leader>sh", "<C-w>s") -- 垂直新增窗口
km.set("n", "<leader>sc", "<C-w>c") -- 关闭当前窗口
km.set("n", "<leader>so", "<C-w>o") -- 关闭其它窗口
-- 窗口跳转
km.set("n", "<A-h>", "<C-w>h")
km.set("n", "<A-j>", "<C-w>j")
km.set("n", "<A-k>", "<C-w>k")
km.set("n", "<A-l>", "<C-w>l")

-- 取消高亮
km.set("n", "<leader>nh", ":nohl<CR>")

--- ----- 插件
-- neo-tree
km.set("n", "<leader>e", ":Neotree<CR>")
-- 切换buffer
km.set("n", "<S-L>", ":bnext<CR>")
km.set("n", "<S-H>", ":bprevious<CR>")
