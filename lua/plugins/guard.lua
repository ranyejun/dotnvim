local ft = require("guard.filetype")
ft("rust"):fmt("rustfmt")
ft("lua"):fmt("stylua")
ft("python"):fmt("black")
ft("sh"):fmt("shfmt")
ft("xml"):fmt("prettier")

