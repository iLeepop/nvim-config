return {
  {
    "mrcjkb/rustaceanvim",
    version = "^5", -- 建议锁定主版本，具体以插件仓库最新说明为准
    lazy = false, -- 插件本身自带按需加载，保持 false 即可
    init = function()
      vim.g.rustaceanvim = {
        server = {
          on_attach = function(client, bufnr)
            local map = function(keys, func, desc)
              vim.keymap.set("n", keys, func, { buffer = bufnr, desc = desc })
            end
            map("<leader>ca", function() vim.cmd.RustLsp("codeAction") end, "Rust Code Action")
            map("<leader>dr", function() vim.cmd.RustLsp("debuggables") end, "Rust Debuggables")
            map("<leader>rr", function() vim.cmd.RustLsp("runnables") end, "Rust Runnables")
            map("K", function() vim.cmd.RustLsp({ "hover", "actions" }) end, "Rust Hover Actions")
          end,
          default_settings = {
            ["rust-analyzer"] = {
              cargo = {
                allFeatures = true,
              },
              checkOnSave = {
                command = "clippy", -- 保存或检查时使用 clippy 提示
              },
            },
          },
        },
      }
    end,
  },
}

