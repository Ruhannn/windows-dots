# ---------- sudo toggle ----------
def sudo-toggle [] {
    let buf = (commandline)
    if ($buf | is-empty) {
        commandline edit --replace $"sudo (history | last | get command)"
    } else if ($buf | str starts-with "sudo ") {
        commandline edit --replace ($buf | str replace "sudo " "")
    } else {
        commandline edit --replace $"sudo ($buf)"
    }
}

# ---------- git auto-fetch ----------
# def git-auto-fetch [] {
#     let interval = ($env.GIT_AUTO_FETCH_INTERVAL? | default 1200 | into int)
#     let r = (^git rev-parse --absolute-git-dir | complete)
#     if $r.exit_code != 0 { return }
#     let marker = ($r.stdout | str trim | path join "FETCH_LAST")
#     let due = if ($marker | path exists) {
#         ((date now) - (ls $marker | get 0.modified)) > ($interval * 1sec)
#     } else { true }
#     if $due {
#         touch $marker
#         with-env {GIT_TERMINAL_PROMPT: "0"} { ^sh -c 'git fetch --all >/dev/null 2>&1 &' }
#     }
# }

# $env.config.hooks.pre_prompt = (
#     $env.config.hooks.pre_prompt? | default [] | append {|| git-auto-fetch }
# )
