local M = {}

local mode_names = {
  n = "NORMAL",
  no = "N-PENDING",
  nov = "N-PENDING",
  noV = "N-PENDING",
  ["no\22"] = "N-PENDING",
  niI = "NORMAL",
  niR = "NORMAL",
  niV = "NORMAL",
  nt = "NORMAL",
  v = "VISUAL",
  vs = "VISUAL",
  V = "V-LINE",
  Vs = "V-LINE",
  ["\22"] = "V-BLOCK",
  ["\22s"] = "V-BLOCK",
  s = "SELECT",
  S = "S-LINE",
  ["\19"] = "S-BLOCK",
  i = "INSERT",
  ic = "INSERT",
  ix = "INSERT",
  R = "REPLACE",
  Rc = "REPLACE",
  Rx = "REPLACE",
  Rv = "V-REPLACE",
  Rvc = "V-REPLACE",
  Rvx = "V-REPLACE",
  c = "COMMAND",
  cv = "EX",
  r = "PROMPT",
  rm = "MORE",
  ["r?"] = "CONFIRM",
  ["!"] = "SHELL",
  t = "TERMINAL",
}

function M.mode()
  return mode_names[vim.api.nvim_get_mode().mode] or "UNKNOWN"
end

function M.filepath()
  local path = vim.fn.expand("%:~:.")
  if path == "" then
    return "[No Name]"
  end
  return path
end

function M.git()
  local status = vim.b.gitsigns_status_dict
  if not status or not status.head or status.head == "" then
    return ""
  end

  local parts = { "git:" .. status.head }

  if (status.added or 0) > 0 then
    parts[#parts + 1] = "+" .. status.added
  end
  if (status.changed or 0) > 0 then
    parts[#parts + 1] = "~" .. status.changed
  end
  if (status.removed or 0) > 0 then
    parts[#parts + 1] = "-" .. status.removed
  end

  return table.concat(parts, " ")
end

return M
