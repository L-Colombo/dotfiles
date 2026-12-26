local enable = vim.lsp.enable
local config = vim.lsp.config

enable({
    "bashls",
    "clangd",
    "clojure_lsp",
    "cssls",
    "emmet_language_server",
    "elixirls",
    "gopls",
    "hls",
    "jdtls",
    "jsonls",
    "laravel_lsp",
    "lua_ls",
    "nixd",
    "ocamllsp",
    "phpactor",
    "pyright",
    "rubocop",
    -- "ruby_lsp",
    "ruff",
    "rust_analyzer",
    "solargraph",
    "tailwindcss",
    "texlab",
    "tinymist",
    "tombi",
    "ts_ls",
    "zls",
})

config("pyright", {
    settings = {
        pyright = {
            disableOrganizeImports = true,
        },
        python = {
            analysis = {
                ignore = { "*" }
            }
        }
    }
})

config("nixd", {
    settings = {
        nixd = {
            nixpkgs = {
                expr = "import <nixpkgs> { }"
            }
        },
        formatting = {
            command = { "nixfmt" }
        }
    }
})
