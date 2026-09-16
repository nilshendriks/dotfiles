return {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
        highlight = {
            comments_only = true,
        },
        keywords = {
            ARCHIVE = { icon = " ", color = "info" },
        },
    },
    event = "VeryLazy",
    keys = {
        {
            "<leader>st",
            function()
                Snacks.picker.todo_comments()
            end,
            desc = "Todo",
        },
        {
            "<leader>sT",
            function()
                Snacks.picker.todo_comments({ keywords = { "TODO", "FIX", "FIXME" } })
            end,
            desc = "Todo/Fix/Fixme",
        },
        {
            "<leader>sA",
            function()
                Snacks.picker.todo_comments({ keywords = { "ARCHIVE" } })
            end,
            desc = "Archive files and components",
        },

        {
            "<leader>xt",
            "<cmd>TodoTrouble<cr>",
            desc = "Todo comments",
        },
    },
}
