-- lua/plugins/onedark.lua
return {
  "navarasu/onedark.nvim",
  config = function()
    require("onedark").setup({
      style = "dark", -- options: 'dark', 'darker', 'cool', 'deep', 'warm', 'warmer', 'light'
      transparent = false,
      term_colors = true,
      ending_tildes = false,
      cmp_itemkind_reverse = false,
    })
    require("onedark").load()
  end,
}
