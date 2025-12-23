if vim.g.vscode then
    return
end
local status, guard = pcall(require, "guard")
if not status then
    vim.notify("not found guard")
    return
end

-- Call setup() LAST!
guard.setup({
    -- the only options for the setup function
    fmt_on_save = true,
    -- Use lsp if no formatter was defined for this filetype
    lsp_as_default_formatter = false,
})

local ft = require("guard.filetype")
ft("rust"):fmt("rustfmt")
ft("lua"):fmt("stylua")
ft("python"):fmt("black")
ft("sh"):fmt("shfmt")
ft("xml"):fmt("prettier")

