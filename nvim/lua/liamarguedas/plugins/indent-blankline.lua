return {
  "lukas-reineke/indent-blankline.nvim",
  main = "ibl",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    require("ibl").setup({
      indent = {
        char = "│", -- solid vertical line
      },
      scope = {
        enabled = true,
        char = "│",
      },
    })
  end,
}
