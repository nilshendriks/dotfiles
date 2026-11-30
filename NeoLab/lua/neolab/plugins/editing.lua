-- Surround (mini.surround), same keys as NeoNirusu.
-- `t` is a tag: saiwt wraps a word in a tag, sdt removes it, srtt changes it.
require("mini.surround").setup({
  mappings = {
    add = "sa",
    delete = "sd",
    find = "sf",
    find_left = "sF",
    highlight = "sh",
    replace = "sr",
    update_n_lines = "sn",
  },
})
