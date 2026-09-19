-- Must be set before copilot.vim loads so it skips its <Tab> map (blink.cmp owns <Tab>)
vim.g.copilot_no_tab_map = true

vim.pack.add { 'https://github.com/github/copilot.vim' }

vim.keymap.set('i', '<C-l>', 'copilot#Accept("")', { expr = true, replace_keycodes = false, desc = 'Copilot accept suggestion' })
