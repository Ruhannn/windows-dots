$env.GIT_AUTO_FETCH_INTERVAL = "1200"
$env.HOME = $env.USERPROFILE

$env.CARAPACE_BRIDGES = 'zsh,fish,bash,inshellisense'

mkdir $nu.cache-dir

carapace _carapace nushell | save --force ($nu.cache-dir | path join 'carapace.nu')
zoxide init nushell | save -f ($nu.home-dir | path join '.zoxide.nu')
