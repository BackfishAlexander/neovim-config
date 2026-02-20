-- This line loads NvChad's default LSP settings
require("nvchad.configs.lspconfig").defaults()

local lspconfig = require "lspconfig"
local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- This is the main setup block with the corrected API call
require("mason-lspconfig").setup {
  -- A list of servers to automatically install if they're not already installed.
  -- Add any servers you use here.
  -- ensure_installed = {
  --   "csharp_ls",
  --   "lua_ls",
  --   "html",
  --   "cssls",
  -- },
  --
  -- This is where the handlers now go.
  handlers = {
    -- This is the default handler. It's called for every server that doesn't have a specific handler below.
    function(server_name)
      lspconfig[server_name].setup {
        capabilities = capabilities,
      }
    end,

    -- Custom setup for csharp_ls (OmniSharp's successor)
    ["csharp_ls"] = function()
      lspconfig.csharp_ls.setup {
        capabilities = capabilities,
        root_dir = lspconfig.util.root_pattern("*.sln", "*.csproj"),
      }
    end,
  },
}
