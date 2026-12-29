return {
  "sindrets/diffview.nvim",
  keys = {
    {
      "<leader>gL",
      "<cmd>DiffviewFileHistory %<cr>",
      mode = "n",
      desc = "File history",
    },
    {
      "<leader>gl",
      function()
        if vim.fn.mode():match("^[vV\22]") then
          vim.cmd("'<,'>DiffviewFileHistory")
        else
          vim.cmd("DiffviewFileHistory")
        end
      end,
      mode = { "n", "v" },
      desc = "Git history",
    },
  },
  config = function(_, opts)
    local close_view = function()
      require("diffview").close()
    end

    opts.keymaps = opts.keymaps or {}
    opts.keymaps.view = opts.keymaps.view or {}
    table.insert(opts.keymaps.view, { "n", "q", close_view, { desc = "Close Diffview" } })
    opts.keymaps.file_panel = opts.keymaps.file_panel or {}
    table.insert(opts.keymaps.file_panel, { "n", "q", close_view, { desc = "Close Diffview" } })
    opts.keymaps.file_history_panel = opts.keymaps.file_history_panel or {}
    table.insert(opts.keymaps.file_history_panel, { "n", "q", close_view, { desc = "Close Diffview" } })

    opts.hooks = opts.hooks or {}
    opts.hooks.view_opened = function(view)
      if view.class:name() == "FileHistoryView" then
        local paths = view.panel.log_options.single_file.path_args or {}
        local label = "Repository"
        if #paths == 1 then
          label = vim.fn.fnamemodify(paths[1], ":t")
        end

        pcall(vim.api.nvim_buf_set_name, view.panel.bufid, "History: " .. label)
        return
      end

      if view.class:name() ~= "DiffView" or type(view.rev_arg) ~= "string" or not view.rev_arg:match("%^!$") then
        return
      end

      local commit = view.right and view.right.commit
      if not commit then
        return
      end

      pcall(vim.api.nvim_buf_set_name, view.panel.bufid, commit:sub(1, 7))
      vim.wo[view.panel.winid].wrap = true
      vim.wo[view.panel.winid].linebreak = true
      vim.wo[view.panel.winid].breakindent = true

      local output, code = view.adapter:exec_sync(
        { "show", "-s", "--format=%an%n%ad%n%n%B", commit },
        view.adapter.ctx.toplevel
      )
      if code ~= 0 or #output < 2 then
        return
      end

      while output[#output] == "" do
        table.remove(output)
      end

      local render = view.panel.render
      view.panel.render = function(panel)
        render(panel)

        local title = panel.components.info.title.comp
        local entries = panel.components.info.entries.comp
        title:add_line("Commit", "DiffviewFilePanelTitle")
        entries:add_line("Author: " .. output[1], "DiffviewFilePanelPath")
        entries:add_line("Date: " .. output[2], "DiffviewFilePanelPath")
        entries:add_line()
        for line = 4, #output do
          entries:add_line(output[line], "DiffviewFilePanelPath")
        end
      end
    end

    require("diffview").setup(opts)
  end,
}
