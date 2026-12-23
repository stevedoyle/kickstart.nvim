-- Org mode for Neovim: agenda, capture, TODO states, scheduling
--  See https://github.com/nvim-orgmode/orgmode
vim.pack.add { 'https://github.com/nvim-orgmode/orgmode' }

-- Prompt for a KR in okrs.org and return its heading title, so a capture
-- template can append to the end of that KR's subtree (under "Check-ins").
local function pick_kr(file)
  local titles = {}
  for _, headline in ipairs(file:get_headlines()) do
    local title = headline:get_title()
    if headline:get_level() == 3 and title:match '^KR:' then
      table.insert(titles, title)
    end
  end
  local choices = { 'Select KR:' }
  for i, title in ipairs(titles) do
    local label = title:gsub('%s*%[[%d/%%]*%]$', ''):gsub('^KR:%s*', '')
    choices[#choices + 1] = ('%d. %s'):format(i, label)
  end
  local n = vim.fn.inputlist(choices)
  return titles[n]
end

require('orgmode').setup {
  org_agenda_files = '~/org/**/*.org',
  org_default_notes_file = '~/org/inbox.org',
  org_todo_keywords = { 'TODO', 'NEXT', 'WAITING', '|', 'DONE', 'CANCELLED' },
  org_capture_templates = {
    t = { description = 'Task', template = '* TODO %?\n  %u' },
    -- OKR check-in: pick a KR, then add a dated line at the end of its subtree
    k = {
      description = 'OKR check-in',
      template = '    - [%<%Y-%m-%d %a>] %?',
      target = '~/org/okrs.org',
      headline = pick_kr,
    },
  },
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
    -- Open tasks linked to a KR via a :KR: property (see okrs.org)
    k = {
      description = 'Tasks linked to a KR',
      types = { { type = 'tags_todo', match = 'KR<>""', org_agenda_overriding_header = 'Tasks by KR' } },
    },
    d = {
      description = 'Day view',
      types = { { type = 'agenda', org_agenda_span = 'day' } },
    },
  },
}
