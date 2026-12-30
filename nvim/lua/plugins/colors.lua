local function stylix_colors()
  local lines = vim.fn.readfile("/etc/stylix/palette.json")
  local palette = vim.json.decode(table.concat(lines, "\n"))
  local colors = {}

  for i = 0, 15 do
    local key = ("base%02X"):format(i)
    local value = palette[key]
    assert(type(value) == "string" and value:match("^%x%x%x%x%x%x$"), "Invalid color: " .. key)
    colors[key] = "#" .. value
  end

  return colors
end

return {
  { "RRethy/base16-nvim", lazy = false, priority = 1000 },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = function()
        local theme = require("base16-colorscheme")
        local ok, colors = pcall(stylix_colors)

        if not ok then
          colors = vim.tbl_extend("force", theme.colorschemes.darkviolet, {
            base04 = "#7b43bf",
            base0B = "#41d9bf",
            base0D = "#326ee6",
          })
          vim.notify_once("Stylix palette unavailable. Using Dark Violet.", vim.log.levels.WARN)
        end

        theme.setup(colors)
      end,
    },
  },
}
