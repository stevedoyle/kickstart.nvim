-- Org mode for Neovim: agenda, capture, TODO states, scheduling
--  See https://github.com/nvim-orgmode/orgmode
vim.pack.add { 'https://github.com/nvim-orgmode/orgmode' }

require('orgmode').setup {
  org_agenda_files = '~/org/**/*.org',
  org_default_notes_file = '~/org/inbox.org',
  org_todo_keywords = { 'TODO', 'NEXT', 'WAITING', '|', 'DONE', 'CANCELLED' },
  -- Views split by category, which defaults to the file name (habits.org -> habits)
  org_agenda_custom_commands = {
    w = {
      description = 'Week without habits',
      types = { { type = 'agenda', org_agenda_category_filter_preset = '-habits' } },
    },
    h = {
      description = 'Habits',
      types = { { type = 'agenda', org_agenda_span = 'day', org_agenda_category_filter_preset = 'habits' } },
    },
    d = {
      description = 'Day view',
      types = { { type = 'agenda', org_agenda_span = 'day' } },
    },
  },
}
