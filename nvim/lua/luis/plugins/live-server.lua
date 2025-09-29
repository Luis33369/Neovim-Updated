return {
  -- (No plugin dependency needed; this just adds commands/keys)
  {
    "nvim-lua/plenary.nvim", -- safe placeholder dependency to ensure lazy loads cleanly
    config = function()
      -- Commands
      vim.api.nvim_create_user_command("LiveServer", function(opts)
        local dir = opts.args ~= "" and opts.args or "."
        vim.fn.jobstart({ "live-server", dir }, { detach = true })
        vim.notify("live-server started in " .. dir)
      end, { nargs = "?", complete = "dir" })

      vim.api.nvim_create_user_command("LiveServerStop", function()
        local cmd = vim.loop.os_uname().sysname == "Windows_NT"
            and { "taskkill", "/IM", "live-server*", "/F" }
            or  { "pkill", "-f", "live-server" }
        vim.fn.jobstart(cmd, { detach = true })
        vim.notify("Requested live-server stop")
      end, {})

      -- Keymaps
      vim.keymap.set("n", "<leader>ls", "<cmd>LiveServer<cr>", { desc = "Start live-server (.)" })
      vim.keymap.set("n", "<leader>lS", "<cmd>LiveServerStop<cr>", { desc = "Stop live-server" })
    end,
  },
}

