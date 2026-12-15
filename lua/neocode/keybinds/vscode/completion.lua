return function(cmp)
    local select = { behavior = cmp.SelectBehavior.Select }

    return cmp.mapping.preset.insert({
        ["<Up>"] = cmp.mapping.select_prev_item(select),
        ["<Down>"] = cmp.mapping.select_next_item(select),
        ["<C-p>"] = cmp.mapping.select_prev_item(select),
        ["<C-n>"] = cmp.mapping.select_next_item(select),
        ["<CR>"] = cmp.mapping.confirm({ select = false }),
        ["<Tab>"] = cmp.mapping.confirm({ select = true }),
        ["<Esc>"] = cmp.mapping.abort(),
        ["<C-Space>"] = cmp.mapping.complete(),
    })
end