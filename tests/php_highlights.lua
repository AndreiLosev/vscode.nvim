-- Headless PHP treesitter highlight tests (vscode.nvim extends).
-- Usage (from repo root):
--   nvim --headless --clean --cmd "set rtp+=<nvim-treesitter>/runtime" --cmd "set rtp+=${PWD}" -l tests/php_highlights.lua

local ts = vim.treesitter

local repo = os.getenv('VSCODE_NVIM_REPO')
if not repo or repo == '' then
    local script = debug.getinfo(1, 'S').source
    if script:sub(1, 1) == '@' then
        script = script:sub(2)
    end
    repo = vim.fs.dirname(vim.fs.dirname(script))
end
local nvim_ts_runtime = os.getenv('NVIM_TS_RUNTIME')
    or (vim.fn.expand('~/.local/share/lvim/lazy/nvim-treesitter/runtime'))
if vim.fn.isdirectory(nvim_ts_runtime) == 0 then
    io.stderr:write('NVIM_TS_RUNTIME must point at nvim-treesitter/runtime\n')
    os.exit(1)
end

vim.opt.runtimepath:append(nvim_ts_runtime)
vim.opt.runtimepath:append(repo)

local parser_dir = vim.fn.stdpath('data') .. '/site/parser'
if vim.fn.filereadable(parser_dir .. '/php.so') == 0 then
    io.stderr:write('Install PHP parsers first, e.g. nvim-treesitter TSInstall php\n')
    os.exit(1)
end

pcall(ts.language.add, 'php_only', { path = parser_dir .. '/php_only.so' })
pcall(ts.language.add, 'php', { path = parser_dir .. '/php.so' })

require('vscode').load('dark')

local function parse_assertions(file)
    local lines = vim.fn.readfile(file)
    local assertions = {}
    for row, line in ipairs(lines) do
        local marker, capture = line:match('//%s*(%+)%s+(!?@[%w%.]+)')
        if marker and capture then
            local col = line:find(marker, 1, true) - 1
            table.insert(assertions, {
                row = row - 1,
                col = col,
                capture = capture,
            })
        end
    end
    return assertions
end

local function captures_at(buf, row, col)
    local captures = {}
    local parser = ts.get_parser(buf, 'php')
    parser:parse(true)

    parser:for_each_tree(function(tstree)
        if not tstree then
            return
        end

        local root = tstree:root()
        local srow, _, erow, _ = root:range()
        if srow > row or erow < row then
            return
        end

        local query = ts.query.get('php', 'highlights')
        if not query then
            return
        end

        for id, node, _ in query:iter_captures(root, buf, row, row + 1) do
            if ts.is_in_node_range(node, row, col) then
                local name = query.captures[id]
                if name ~= 'conceal' and name ~= 'spell' then
                    captures[name] = true
                end
            end
        end
    end)

    return captures
end

local files = vim.fn.glob(repo .. '/tests/query/highlights/php/*.php', 1, 1)
if #files == 0 then
    io.stderr:write('No PHP highlight fixtures found\n')
    os.exit(1)
end

local failures = 0
for _, file in ipairs(files) do
    local assertions = parse_assertions(file)
  local buf = vim.fn.bufadd(file)
  vim.fn.bufload(file)

    for _, assertion in ipairs(assertions) do
        local caps = captures_at(buf, assertion.row, assertion.col)
        local expected = assertion.capture
        if expected:sub(1, 1) == '!' then
            local name = expected:sub(2)
            if caps[name] then
                failures = failures + 1
                io.stderr:write(
                    string.format(
                        '%s:%d:%d: expected absent %s, got %s\n',
                        file,
                        assertion.row + 1,
                        assertion.col + 1,
                        name,
                        vim.inspect(vim.tbl_keys(caps))
                    )
                )
            end
        elseif not caps[expected] then
            failures = failures + 1
            io.stderr:write(
                string.format(
                    '%s:%d:%d: expected %s, captures %s\n',
                    file,
                    assertion.row + 1,
                    assertion.col + 1,
                    expected,
                    vim.inspect(vim.tbl_keys(caps))
                )
            )
        end
    end
end

if failures > 0 then
    io.stderr:write(string.format('%d assertion(s) failed\n', failures))
    os.exit(1)
end

print('OK php highlight queries (' .. #files .. ' files)')