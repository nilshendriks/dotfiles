return {
    "kdheepak/tabline.nvim",
    dependencies = {
        "ThePrimeagen/harpoon",
    },
    config = function()
        require("tabline").setup({
            enable = false,
            options = {
                show_tabs_only = true,
            },
        })
    end,
}
