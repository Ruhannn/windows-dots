alias mv = mv -i
alias cp = cp -i

alias u = winget uninstall
alias i = winget install
alias r = winget uninstall
alias s = winget search

alias h = history
alias gc = git clone

alias tree = eza -T --icons --sort=name

alias gitls = serie
alias bx = bunx --bun
alias b = bun
alias wr = wrangler

alias ytm = yt-dlp -f "bestaudio" -x --audio-format mp3 --audio-quality 0 -o ($nu.home-dir | path join 'main' 'Video' 'Youtube' 'audio' '%(title).200s.%(ext)s')
alias ytv = yt-dlp -f "bv*+ba/best" --merge-output-format mp4 -o ($nu.home-dir | path join 'main' 'Video' 'Youtube' 'video' '%(title).200s.%(ext)s')
