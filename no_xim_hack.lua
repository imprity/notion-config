
-- hack to fix a bug where notion query doesn't work
-- when XMODIFIERS=@im=fcitx
--
-- so I made a start_notion_no_xim.sh 
--
-- 1. save XMODIFIERS value at NOTION_XMODIFIERS env var
-- 2. start notion with XMODIFIERS unset
--
-- in here, we'll try to override notion's exec functions

;(function()
    local val = os.getenv("NOTION_XMODIFIERS")
    if not val or val == "" then return end

    -- single-quote for sh: ' -> '\''
    local prefix = "export XMODIFIERS='" .. val:gsub("'", "'\\''") .. "'; "

    local og_exec = ioncore.exec
    ioncore.exec = function(cmd, ...)
        return og_exec(prefix .. cmd, ...)
    end
    exec = ioncore.exec

    local og_exec_on = ioncore.exec_on
    ioncore.exec_on = function(reg, cmd, ...)
        return og_exec_on(reg, prefix .. cmd, ...)
    end
end)()
