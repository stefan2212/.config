-- Carried over 1:1. `lazyvim.plugins.extras.dap.core` (imported in lazy.lua)
-- provides its own default keys for the same plugin. Those are kept, except
-- the ones that would shadow ours: same lhs (dc/db/dB), or a prefix of ours
-- (<leader>ds -> <leader>dsi..., <leader>dP -> <leader>dPt/dPc). Ours come
-- last so they win.
local ours = { ["<leader>dc"] = true, ["<leader>db"] = true, ["<leader>dB"] = true, ["<leader>ds"] = true, ["<leader>dP"] = true }

return {
  "mfussenegger/nvim-dap",
  dependencies = {
    "rcarriga/nvim-dap-ui",
    "nvim-neotest/nvim-nio",
    "mason-org/mason.nvim",
    "jay-babu/mason-nvim-dap.nvim",
    "leoluz/nvim-dap-go",
    "mfussenegger/nvim-dap-python",
  },
  keys = function(_, keys)
    local dap = require("dap")
    local dapui = require("dapui")
    local result = vim.tbl_filter(function(k)
      return not ours[k[1]]
    end, keys)
    vim.list_extend(result, {
      { "<leader>dc", dap.continue, desc = "Debug: Start/Continue" },
      {
        "<leader>dPt",
        function()
          require("dap-python").test_method()
        end,
        desc = "Debug Method",
        ft = "python",
      },
      {
        "<leader>dPc",
        function()
          require("dap-python").test_class()
        end,
        desc = "Debug Class",
        ft = "python",
      },
      { "<leader>dsi", dap.step_into, desc = "Debug: Step Into" },
      { "<leader>dso", dap.step_over, desc = "Debug: Step Over" },
      { "<leader>dsO", dap.step_out, desc = "Debug: Step Out" },
      { "<leader>db", dap.toggle_breakpoint, desc = "Debug: Toggle Breakpoint" },
      {
        "<leader>dB",
        function()
          dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
        end,
        desc = "Debug: Set Breakpoint",
      },
      { "<F7>", dapui.toggle, desc = "Debug: See last session result." },
    })
    return result
  end,

  config = function()
    local dap = require("dap")
    local dapui = require("dapui")

    dapui.setup()
    require("dap-go").setup({
      dap_configurations = {
        {
          type = "go",
          name = "Attach remote",
          mode = "remote",
          request = "attach",
        },
      },
      delve = {},
      tests = {
        verbose = false,
      },
    })
    require("dap-python").setup("/opt/homebrew/bin/python3")
    vim.api.nvim_set_hl(0, "DapBreakpoint", { ctermbg = 0, fg = "#993939", bg = "#31353f" })
    vim.api.nvim_set_hl(0, "DapLogPoint", { ctermbg = 0, fg = "#61afef", bg = "#31353f" })
    vim.api.nvim_set_hl(0, "DapStopped", { ctermbg = 0, fg = "#98c379", bg = "#31353f" })
    dap.listeners.before.attach.dapui_config = function()
      dapui.open()
    end
    dap.listeners.before.launch.dapui_config = function()
      dapui.open()
    end
    dap.listeners.before.event_terminated.dapui_config = function()
      dapui.close()
    end
    dap.listeners.before.event_exited.dapui_config = function()
      dapui.close()
    end
  end,
}
