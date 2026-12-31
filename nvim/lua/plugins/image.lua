return {
  {
    -- Loaded eagerly because the image module intercepts BufReadCmd to replace
    -- the raw binary buffer content. Lazy-loading on filetype is too late.
    -- Only the image module is configured, so startup cost stays small.
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      image = {
        enabled = true,
        doc = {
          -- Keep image rendering out of markdown and other document buffers
          -- so editing stays fast.
          enabled = false,
        },
      },
    },
    config = function(_, opts)
      require("snacks").setup(opts)

      -- Workaround for https://github.com/folke/snacks.nvim/issues/2896
      -- Switching away from an image buffer sets placement.hidden = true.
      -- On return the flag was never reset, so the image rendered blank or
      -- stayed on the loading placeholder. Reset it when a window shows the buffer.
      local placement = require("snacks.image.placement")
      local update = placement.update
      placement.update = function(self, ...)
        if self.hidden and #self:wins() > 0 then
          self.hidden = false
        end
        return update(self, ...)
      end
    end,
  },
}
