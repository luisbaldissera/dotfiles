return {
  "sindrets/diffview.nvim",
  config = function(_, opts)
    local actions = require("diffview.actions")

    opts.keymaps = opts.keymaps or {}
    opts.keymaps.view = opts.keymaps.view or {}
    table.insert(opts.keymaps.view, { "n", "q", actions.close, { desc = "Close Diffview" } })

    opts.hooks = opts.hooks or {}
    opts.hooks.view_opened = function(view)
      if view.class:name() ~= "DiffView" or type(view.rev_arg) ~= "string" or not view.rev_arg:match("%^!$") then
        return
      end

      local range = view.adapter.Rev.to_range(view.left, view.right)
      if range then
        view.commit_log_panel:update(range)
      end
    end

    require("diffview").setup(opts)
  end,
}
