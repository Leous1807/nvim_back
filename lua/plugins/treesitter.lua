return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      local status_ok, config = pcall(require, "nvim-treesitter.configs")
      if not status_ok then
        return
      end

      config.setup({
        auto_install = true,
        ensure_installed = {
          "c",
          "cpp",
          "rust",
          "python",
          "java",
          "bash",
          "json",
          "lua",
        },
        highlight = { enable = true },
        indent = { enable = false },
      })
    end
  }
}
