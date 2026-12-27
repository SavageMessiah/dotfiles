function fish_prompt --description 'Write out the prompt'
    set -l last_status $status
    set -l normal (set_color --reset)
    set -l status_color (set_color brgreen)
    set -l cwd_color (set_color $fish_color_cwd)
    set -l vcs_color (set_color brpurple)
    set -l prompt_status ""

    # Since we display the prompt on a new line allow the directory names to be longer.
    set -q fish_prompt_pwd_dir_length
    or set -lx fish_prompt_pwd_dir_length 0

    # Color the prompt in red on error
    if test $last_status -ne 0
        set status_color (set_color $fish_color_error)
        set prompt_status $status_color "[" $last_status "] " $normal
    end

    set -lx __fish_git_prompt_show_informative_status true
    echo -n -s $cwd_color (prompt_pwd) $vcs_color (fish_vcs_prompt) $normal ' ' $prompt_status
    if test $CMD_DURATION -gt 1000
        echo -n 'took '
        set -l secs (math -s1 "$CMD_DURATION / 1000 % 60")
        set -l mins (math -s0 "$CMD_DURATION / 60000 % 60")
        set -l hours (math -s0 "$CMD_DURATION / 3600000")

        set_color yellow
        test $hours -gt 0; and echo -n "$hours"h
        test $mins -gt 0; and echo -n "$mins"m
        echo -n "$secs"s
        set_color normal
    end
    echo
    switch $fish_bind_mode
        case default
            set_color --bold yellow
            printf '<'
        case insert
            set_color --bold green
            printf '>'
        case replace_one
            set_color --bold green
            printf 'r>'
        case replace
            set_color --bold cyan
            printf 'r>'
        case visual
            set_color --bold magenta
            printf '>'
        case operator f F t T
            set_color --bold cyan
            printf '<'
    end
    echo -n -s ' ' $normal
end
