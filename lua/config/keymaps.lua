-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Delete without copying (via register of black hole "_")
vim.keymap.set({ "n", "x" }, "d", '"_d', { desc = "Delete without yanking" })
vim.keymap.set({ "n", "x" }, "dd", '"_dd', { desc = "Delete line without yanking" })
vim.keymap.set({ "n", "x" }, "D", '"_D', { desc = "Delete all line after cursor" })


-- Функция для экранирования обратных слешей внутри двойных и одинарных кавычек
local function escape_backslashes_in_quotes()
  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  
  -- Вспомогательная функция для замены внутри найденной строки в кавычках
  local function replace_slashes(match)
    return match:gsub("\\", "\\\\")
  end

  for i, line in ipairs(lines) do
    -- Обработка двойных кавычек "..."
    line = line:gsub('"(.-)"', replace_slashes)
    -- Обработка одинарных кавычек '...'
    line = line:gsub("'(.-)'", replace_slashes)
    lines[i] = line
  end

  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
end

-- Назначение комбинации клавиш (например, <leader>bs)
-- vim.keymap.set('n', '<leader>bs', escape_backslashes_in_quotes, { 
--   desc = 'Заменить \\ на \\\\ внутри кавычек' 
-- })

vim.keymap.set('v', '<leader>bs', [[:s/["']\zs[^"']*\ze["']/\=substitute(submatch(0), '\\', '\\\\', 'g')/g<CR>]], { 
  silent = true,
  desc = 'Заменить \\ на \\\\ в кавычках (выделение)' 
})
