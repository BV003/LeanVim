-- VSCode 式的界面配色（文件树、标签栏）：从当前主题的基础颜色推算，不依赖具体主题，换主题后自动重算。
--   侧栏比编辑区略暗，失去焦点也不变暗；标签栏最暗，当前标签与编辑区同色。
local api = vim.api

local function get(name, attr)
  return api.nvim_get_hl(0, { name = name, link = false })[attr]
end

-- 第一个定义了该属性的组
local function first(attr, names)
  for _, name in ipairs(names) do
    local v = get(name, attr)
    if v then
      return v
    end
  end
end

-- 按比例混合两种颜色（24 位整数）：a 占 alpha
local function blend(a, b, alpha)
  local out = 0
  for _, shift in ipairs({ 65536, 256, 1 }) do
    local ca, cb = math.floor(a / shift) % 256, math.floor(b / shift) % 256
    out = out + math.floor(ca * alpha + cb * (1 - alpha) + 0.5) * shift
  end
  return out
end

local function apply()
  local fg, bg = get("Normal", "fg"), get("Normal", "bg")
  if not (fg and bg) then
    return -- 透明背景等无法推算的情况，交给主题和插件的默认配色
  end
  local sidebar = blend(bg, 0x000000, 0.85)
  local bar = blend(bg, 0x000000, 0.72)
  local dim = blend(fg, bg, 0.85)
  local muted = get("Comment", "fg") or blend(fg, bg, 0.5)

  local groups = {
    NeoTreeNormal = { fg = dim, bg = sidebar },
    NeoTreeNormalNC = { fg = dim, bg = sidebar },
    NeoTreeEndOfBuffer = { fg = sidebar, bg = sidebar },
    NeoTreeWinSeparator = { fg = bar, bg = bar },
    NeoTreeCursorLine = { bg = get("Visual", "bg") },
    NeoTreeRootName = { fg = fg, bold = true },
    NeoTreeFileName = { fg = dim },
    NeoTreeIndentMarker = { fg = blend(fg, bg, 0.15) },
    NeoTreeGitUntracked = { fg = first("fg", { "GitSignsAdd", "Added" }) },
    NeoTreeGitIgnored = { fg = muted },

    LeanTabFill = { bg = bar },
    LeanTab = { fg = muted, bg = bar },
    LeanTabSel = { fg = fg, bg = bg },
    LeanTabExplorer = { fg = dim, bg = sidebar, bold = true },
  }
  for name, spec in pairs(groups) do
    api.nvim_set_hl(0, name, spec)
  end
end

api.nvim_create_autocmd("ColorScheme", {
  group = api.nvim_create_augroup("user_colors", { clear = true }),
  callback = apply,
})
apply()
