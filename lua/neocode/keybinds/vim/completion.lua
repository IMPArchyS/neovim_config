return function(cmp)
    local select = { behavior = cmp.SelectBehavior.Select }

    return cmp.mapping.preset.insert({
        ["<C-p>"] = cmp.mapping.select_prev_item(select),
        ["<C-n>"] = cmp.mapping.select_next_item(select),
        ["<C-y>"] = cmp.mapping.confirm({ select = true }),
        ["<C-e>"] = cmp.mapping.abort(),
        ["<C-Space>"] = cmp.mapping.complete(),
    })
end