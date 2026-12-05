return{
     "nvim-mini/mini.nvim",
     event = "InsertEnter",
     opts = {
    -- ========== mini.pairs ==========
    pairs = {
      modes = {
        insert = true,
        command = true,
        terminal = false,
      },
      skip_next = [=[[%w%%%'%[%"%.%`%$]]=],
      skip_ts = { "string" },
      skip_unbalanced = true,
      markdown = true,
    },

    -- ========== mini.surround 新增 ==========
    surround = {
      -- 核心映射：这是黄金快捷键！
      mappings = {
        add = "sa",    -- add surround：选中内容包一层
        delete = "sd", -- delete surround：删掉外层包裹
        replace = "sr",-- replace surround：把 " 换成 ( / [ / '
        find = "sf",   -- find：跳到包裹符号
        find_left = "sF",
        highlight = "sh", -- 高亮包裹
        update_n_lines = "sn", -- 更新行范围
      },

      -- 允许的包裹符号
      -- 成对：() [] {} <> "" '' ``
      -- 也可以自定义加别的
      -- custom_surrounds = {
        -- ["b"] = { output = { left = "(", right = ")" } },
        -- ["s"] = { output = { left = "[", right = "]" } },
        -- ["c"] = { output = { left = "{", right = "}" } },
        -- ["q"] = { output = { left = '"', right = '"' } },
        -- ["a"] = { output = { left = "'", right = "'" } },
      -- },

      -- 搜索包裹时最多往前/往后看多少行
      n_lines = 20,

      -- 是否自动更新行范围，保持准
      update_n_lines = true,
    },
  },

  config = function(_, opts)
    -- 同时启动 pairs + surround
    require("mini.pairs").setup(opts.pairs)
    require("mini.surround").setup(opts.surround)
  end,
}
