$env.config.completions.algorithm = "fuzzy"
$env.config.completions.case_sensitive = false
$env.config.show_banner = false

$env.config.history = {
  max_size: 5000
  sync_on_enter: true
  file_format: "sqlite"
  isolation: false
}

$env.config.hooks.pre_execution = (
    $env.config.hooks.pre_execution? | default [] | append {||
        let first = (
            commandline
            | str trim
            | split row --regex '\s+'
            | first
        )

        $env.PROMPT_GAP = if $first == "clear" {
            ""
        } else {
            "\n"
        }
    }
)

$env.config.completions.external.completer = {|place|
    let result = ^carapace $place.command.0 nushell ...$place.command | from json

    if ($result | is-empty) {
        null
    } else {
        $result
    }
}

source nu/aliases.nu
source nu/functions.nu
source nu/plugin.nu


source ($nu.home-dir | path join '.zoxide.nu')


source nu/keybinding.nu

source nu\theme.nu
source nu/prompt.nu
