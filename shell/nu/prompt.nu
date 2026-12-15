# --- colors ---
def prompt-colors [] {
    let defaults = {c1: "#dcbce1", c2: "#a9c7ff", c3: "#d6e3ff", c4: "#d9e3f9"}
    $defaults
}

def paint [color: string, text: string] {
    $"(ansi --escape {fg: $color})($text)(ansi reset)"
}

# --- segments ---
def prompt-git [] {
    let r = try { ^git -C $env.PWD symbolic-ref --quiet --short HEAD | complete } catch { null }
    if $r == null or $r.exit_code != 0 {
        ""
    } else {
        $" ($r.stdout | str trim)"
    }
}

def prompt-duration [] {
    let secs = (($env.CMD_DURATION_MS? | default 0 | into int) // 1000)
    if $secs < 1 { return "" }
    let m = $secs // 60
    let s = $secs mod 60
    if $m > 0 { $" took ($m)m ($s)s " } else { $" took ($s)s " }
}

def prompt-char [] {
    let c = (prompt-colors)
    let ok = (($env.LAST_EXIT_CODE? | default 0) == 0)
    paint (if $ok { $c.c1 } else { $c.c2 }) "󰄛"
}

def prompt-full [] {
    let c = (prompt-colors)
    let home = $env.HOME
    let pwd = if ($env.PWD | str starts-with $home) {
        $env.PWD | str replace $home "~"
    } else {
        $env.PWD
    }

    let user = ($env.USERNAME? | default $env.USER? | default "")
    let line1 = [
        (if ($user | is-not-empty) { paint $c.c2 $"($user) " })
        (paint $c.c3 $pwd)
        (paint $c.c4 (prompt-git))
        (paint $c.c1 (prompt-duration))
    ] | str join

    let gap = ($env.PROMPT_GAP? | default "")
    $"($gap)($line1)\n(prompt-char) "
}

# --- wire it up ---
$env.PROMPT_GAP = ""
$env.PROMPT_COMMAND = {|| prompt-full }
$env.PROMPT_COMMAND_RIGHT = {|| "" }
$env.PROMPT_INDICATOR = ""
$env.PROMPT_INDICATOR_VI_INSERT = ""
$env.PROMPT_INDICATOR_VI_NORMAL = ""

# short prompt after you press Enter (your set-short-prompt)
$env.TRANSIENT_PROMPT_COMMAND = {|| $"(prompt-char) " }
$env.TRANSIENT_PROMPT_COMMAND_RIGHT = {|| "" }
$env.TRANSIENT_PROMPT_INDICATOR = ""
$env.TRANSIENT_PROMPT_INDICATOR_VI_INSERT = ""
$env.TRANSIENT_PROMPT_INDICATOR_VI_NORMAL = ""

# blank line before each prompt, except right after `clear`
$env.config.hooks.pre_execution = (
    $env.config.hooks.pre_execution? | default [] | append {||
        let first = (commandline | str trim | split row --regex '\s+' | first)
        $env.PROMPT_GAP = if $first == "clear" { "" } else { "\n" }
    }
)
