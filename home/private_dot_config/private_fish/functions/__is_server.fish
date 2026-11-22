function __is_server
    if set -q XDG_CONFIG_HOME
        set --function config $XDG_CONFIG_HOME/chezmoi/chezmoi.toml
    else
        set --function config ~/.config/chezmoi/chezmoi.toml
    end
    test -r $config; or return 1

    set --local in_data 0
    for line in (string trim -- < $config)
        if string match --quiet --regex '^\[[^]]+\]$' -- $line
            if test "$line" = "[data]"
                set in_data 1
            else
                set in_data 0
            end
            continue
        end
        if test $in_data -eq 1; and string match --quiet --regex '^profile\s*=\s*"server"$' -- $line
            return 0
        end
    end

    return 1
end
