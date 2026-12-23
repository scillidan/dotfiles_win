-- Expand single-line doskey aliases before other onfilterinput handlers.
-- Clink runs Lua onfilterinput before doskey expansion, so aliases pointing to
-- Lua-only commands (like clink-wd's `wd`) never trigger the plugin otherwise.
clink.onfilterinput(function(text)
    local lines = os.resolvealias(text)
    if lines and #lines == 1 and lines[1] ~= text then
        return lines[1] -- no `false` second value: pass expanded line to next handlers
    end
end)
