local status, dapui = pcall(require, "dapui")
if not status then
    vim.notify("not found dapui")
    return
end
local status, dap = pcall(require, "dap")
if not status then
    vim.notify("not found dap")
    return
end
-- dapui.Config = {
--   controls = {
--       element = "repl",
--       enabled = true,
--       icons = {
--         disconnect = "",
--         pause = "",
--         play = "",
--         run_last = "",
--         step_back = "",
--         step_into = "",
--         step_out = "",
--         step_over = "",
--         terminate = ""
--       }
--     },
--     element_mappings = {},
--     expand_lines = true,
--     floating = {
--       border = "single",
--       mappings = {
--         close = { "q", "<Esc>" }
--       }
--     },
--     force_buffers = true,
--     icons = {
--       collapsed = "",
--       current_frame = "",
--       expanded = ""
--     },
--     layouts = { {
--         elements = { {
--             id = "scopes",
--             size = 0.25
--           }, {
--             id = "breakpoints",
--             size = 0.25
--           }, {
--             id = "stacks",
--             size = 0.25
--           }, {
--             id = "watches",
--             size = 0.25
--           } },
--         position = "left",
--         size = 40
--       }, {
--         elements = { {
--             id = "repl",
--             size = 0.5
--           }, {
--             id = "console",
--             size = 0.5
--           } },
--         position = "bottom",
--         size = 10
--       } },
--     mappings = {
--       edit = "e",
--       expand = { "<CR>", "<2-LeftMouse>" },
--       open = "o",
--       remove = "d",
--       repl = "r",
--       toggle = "t"
--     },
--     render = {
--       indent = 1,
--       max_value_lines = 100
--     }
-- }
dapui.setup()

dap.listeners.after.event_initialized["dapui_config"] = function()
  dapui.open()
  -- dap.repl.open()
end

dap.listeners.before.event_terminated["dapui_config"] = function()
    dapui.close({})
    -- dap.repl.close()
end

dap.listeners.before.event_exited["dapui_config"] = function()
    dapui.close({})
    -- dap.repl.close()
end
