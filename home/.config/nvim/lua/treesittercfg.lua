local ll = { "bash", "c", "cpp", "css", "html", "javascript", "json", "kuai", "lua", "python", "rust", "toml", "typescript",
    "yaml", "vim", "tablegen", "mlir" };

vim.filetype.add({ extension = { ku = "kuai" } })

vim.api.nvim_create_autocmd("User", {
    pattern = "TSUpdate",
    callback = function()
        require("nvim-treesitter.parsers").kuai = {
            install_info = {
                url = "https://github.com/yslib/tree-sitter-kuai",
                queries = "queries/neovim",
            },
        }
    end,
})

-- main branch of treesitter need tree-sitter cli to build parser, the recommand way to install it is using cargo or npm
require 'nvim-treesitter'.setup {
    -- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
    install_dir = vim.fn.stdpath('data') .. '/site',
}
require 'nvim-treesitter'.install(ll)

vim.api.nvim_create_autocmd('FileType', {
    pattern = ll,
    callback = function(ev)
        if vim.treesitter.get_parser(ev.buf) then
            vim.treesitter.start(ev.buf)
        end
    end,
})
