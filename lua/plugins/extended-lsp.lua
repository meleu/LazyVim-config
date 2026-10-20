return {
  "neovim/nvim-lspconfig",
  opts = {
    inlay_hints = { enabled = false },
    servers = {
      regols = { enabled = false },

      -- the default root_dir stops at the first dir with any *.rego file,
      -- hiding packages from parent dirs (e.g. "Unresolved reference")
      regal = {
        root_dir = function(bufnr, on_dir)
          on_dir(vim.fs.root(bufnr, { ".regal", ".regal.yaml", ".git" }))
        end,
      },
      ["*"] = {
        keys = {
          -- I want to use gr for "Go Replace" (ReplaceWithRegister plugin)
          { "gr", false },

          -- use gR to "Go to References"
          {
            "gR",
            function()
              Snacks.picker.lsp_references()
            end,
            nowait = true,
            desc = "References",
          },

          -- use gh to "hover documentation"
          { "gh", vim.lsp.buf.hover, desc = "Hover" },
        },
      },
    },
  },
}
