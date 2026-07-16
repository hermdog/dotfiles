return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        -- Set the layout for the explorer picker
        sources = {
          explorer = {
            layout = {
              layout = {
                position = "right",
              },
            },
          },
        },
      },
      bigfile = {
      enabled = true,
      notify = true, -- Shows a popup when a big file is detected
      size = 5 * 1024 * 1024, -- Size in bytes (1.5MB default)
      line_length = 1000, -- Average line length limit
      },
    },
  },
}
