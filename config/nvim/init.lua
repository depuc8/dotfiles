vim.opt.termguicolors = true
vim.opt.number = true
vim.opt.laststatus = 2
vim.cmd.colorscheme("kitty-firewatch")

-- Statusline matching the kitty theme
local modes = {
  n = { "NORMAL", "StlN" }, i = { "INSERT", "StlI" }, v = { "VISUAL", "StlV" }, V = { "V-LINE", "StlV" },
  ["\22"] = { "V-BLOCK", "StlV" }, R = { "REPLACE", "StlR" }, c = { "COMMAND", "StlC" }, t = { "TERMINAL", "StlI" },
}
function _G.stl()
  local m = modes[vim.fn.mode()] or { "?", "StlN" }
  return table.concat({
    "%#StlM_" .. m[2]:sub(4) .. "# " .. m[1] .. " ",
    "%#StlInfo# %f ", "%#StlMod#%m", "%#StatusLine#%=",
    "%#StlInfo# %y ", "%#StlM_" .. m[2]:sub(4) .. "# %l:%c  %p%% ",
  })
end
local function stl_hl()
  for k, g in pairs({ N = "Stl_N", I = "Stl_I", V = "Stl_V", R = "Stl_R", C = "Stl_C" }) do
    vim.api.nvim_set_hl(0, "StlM_" .. k, vim.api.nvim_get_hl(0, { name = g }))
  end
  vim.api.nvim_set_hl(0, "StlInfo", vim.api.nvim_get_hl(0, { name = "Stl_Info" }))
  vim.api.nvim_set_hl(0, "StlMod", vim.api.nvim_get_hl(0, { name = "Stl_Mod" }))
end
stl_hl()
vim.api.nvim_create_autocmd("ColorScheme", { callback = stl_hl })
vim.o.statusline = "%!v:lua.stl()"
vim.o.showmode = false

-- Plugins (built-in vim.pack)
vim.pack.add({
  "https://github.com/windwp/nvim-autopairs",
  { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
})

require("nvim-autopairs").setup({})

require("blink.cmp").setup({
  keymap = {
    preset = "none",
    ["<Tab>"] = { "snippet_forward", "fallback" },
    ["<S-Tab>"] = { "snippet_backward", "fallback" },
    ["<CR>"] = { "fallback" },
    ["<C-Space>"] = { "show", "hide" },
    ["<C-n>"] = { "select_next", "fallback" },
    ["<C-p>"] = { "select_prev", "fallback" },
    ["<C-y>"] = { "accept", "fallback" },
    ["<C-e>"] = { "hide" },
  },
  completion = {
    list = { selection = { preselect = true, auto_insert = false } },
    menu = { border = "rounded", auto_show = false },
    documentation = { auto_show = false, window = { border = "rounded" } },
  },
  sources = { default = { "lsp", "path", "snippets", "buffer" } },
  fuzzy = { implementation = "prefer_rust_with_warning" },
})

-- Tab settings
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.smartindent = true
