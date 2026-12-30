return {
  {
    "folke/noice.nvim",
    opts = function(_, opts)
      table.insert(opts.routes, 1, {
        filter = { event = "msg_show", kind = { "shell_out", "shell_err", "shell_ret" } },
        view = "split",
      })
    end,
  },
}
