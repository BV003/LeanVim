vim.pack.add({ "https://github.com/rebelot/kanagawa.nvim" })

require("kanagawa").setup({
  dimInactive = true,
  -- 文件树和标签栏的 VSCode 式配色：侧栏比编辑区略暗且不随焦点变暗；
  -- 标签栏底色最暗，当前标签与编辑区同色，像是"长"在编辑区上。
  overrides = function(colors)
    local ui, syn, vcs = colors.theme.ui, colors.theme.syn, colors.theme.vcs
    local sidebar = { fg = ui.fg_dim, bg = ui.bg_m1 }
    return {
      NeoTreeNormal = sidebar,
      NeoTreeNormalNC = sidebar,
      NeoTreeEndOfBuffer = { fg = ui.bg_m1, bg = ui.bg_m1 },
      NeoTreeWinSeparator = { fg = ui.bg_m3, bg = ui.bg_m3 },
      NeoTreeCursorLine = { bg = ui.bg_visual },
      NeoTreeRootName = { fg = ui.fg, bold = true },
      NeoTreeFileName = { fg = ui.fg_dim },
      NeoTreeIndentMarker = { fg = ui.bg_p2 },
      NeoTreeGitUntracked = { fg = vcs.added },
      NeoTreeGitIgnored = { fg = syn.comment },

      LeanTabFill = { bg = ui.bg_m3 },
      LeanTab = { fg = syn.comment, bg = ui.bg_m3 },
      LeanTabSel = { fg = ui.fg, bg = ui.bg },
      LeanTabExplorer = { fg = ui.fg_dim, bg = ui.bg_m1, bold = true },
    }
  end,
})
vim.cmd.colorscheme("kanagawa-wave")
