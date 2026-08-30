return {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
        local harpoon = require("harpoon")

        harpoon:setup({
            settings = {
                save_on_toggle = true,
                sync_on_ui_close = true,
            },
        })

        require("harpoon-tabline").setup()

        -- Add keymaps
        vim.keymap.set("n", "<leader>a", function()
            harpoon:list():add()
        end, { desc = "Add buffer to Harpoon" })
        vim.keymap.set("n", "<C-e>", function()
            harpoon.ui:toggle_quick_menu(harpoon:list())
        end, { desc = "Toggle Harpoon menu" })

        -- Select specific buffers (first 2 pinned buffers example)
        vim.keymap.set("n", "<C-h>", function()
            harpoon:list():select(1)
        end)
        vim.keymap.set("n", "<C-t>", function()
            harpoon:list():select(2)
        end)

        -- Navigate next/previous
        vim.keymap.set("n", "<C-n>", function()
            harpoon:list():next()
        end)
        vim.keymap.set("n", "<C-p>", function()
            harpoon:list():prev()
        end)

        -- number jump
        for i = 1, 4 do
            vim.keymap.set("n", "<leader>" .. i, function()
                harpoon:list():select(i)
            end, { desc = "Harpoon file " .. i })
        end
    end,
}
