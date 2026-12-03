return {
  "hedyhli/markdown-toc.nvim",
  ft = "markdown",
  cmd = {"Mtoc"},
  opts = {
    -- github 风格锚点，和 github 保持一致
    -- slugify = "github",
    -- 目录范围：从 # 到 ###
    auto_update = true,
    min_level = 1,
    max_level = 6,

    -- Table or boolean. Set to true to use these defaults, set to false to disable completely.
    -- Fences are needed for the update/remove commands, otherwise you can
    -- manually select ToC and run update.
    fences = {
      enabled = true,
      -- These fence texts are wrapped within "<!-- % -->", where the '%' is
      -- substituted with the text.
      start_text = "mtoc-start",
      end_text = "mtoc-end"
      -- An empty line is inserted on top and below the ToC list before the being
      -- wrapped with the fence texts, same as vim-markdown-toc.
    },
    toc_list = {
      -- string or list of strings (for cycling)
      -- If cycle_markers = false and markers is a list, only the first is used.
      -- You can set to '1.' to use a automatically numbered list for ToC (if
      -- your markdown render supports it).
      markers = {'*', '1.'},
      cycle_markers = true,
      -- Example config for cycling markers:
      ----- markers = {'*', '+', '-'},
      ----- cycle_markers = true,
    },
  },
  keys = {
    { "<leader>toc", "<cmd>Mtoc<cr>", desc = "Markdown TOC generate / update" },
  },
}

