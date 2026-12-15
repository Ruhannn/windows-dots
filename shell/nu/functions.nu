def dskill [] {
    let containers = (docker ps -aq | lines)
    if ($containers | is-not-empty) { docker stop ...$containers; docker rm -f ...$containers }
    let images = (docker images -aq | lines)
    if ($images | is-not-empty) { docker rmi -f ...$images }
    let volumes = (docker volume ls -q | lines)
    if ($volumes | is-not-empty) { docker volume rm ...$volumes }
    docker network prune -f
}

def pull [remote?: string] {
  let branch = (git rev-parse --abbrev-ref HEAD | str trim)
  git pull --rebase -q ($remote | default "origin") $branch
}

def push [remote?: string] {
  let branch = (git rev-parse --abbrev-ref HEAD | str trim)
  git push -q ($remote | default "origin") $branch
}

def c [msg?: string] {
  git add (git rev-parse --show-toplevel | str trim)
  git commit -a -m ($msg | default "Commit")
}

def cpush [msg?: string] {
  c ($msg | default "Commit")
  pull
  push
}

def ghs [user?: string, --noreply] {
  if ($user | is-empty) { gh auth status; return }

  gh auth switch --user $user
  if $env.LAST_EXIT_CODE != 0 { return }
  gh auth setup-git

  let login = (gh api user -q ".login" | str trim)
  let id = (gh api user -q ".id" | str trim)
  let name = (gh api user -q ".name // .login" | str trim)
  mut email = (gh api user -q ".email // empty" | str trim)

  if $noreply or ($email | is-empty) {
    $email = $"($id)+($login)@users.noreply.github.com"
  }

  git config --global user.name $name
  git config --global user.email $email
  print $"now: ($login) <($email)>"
}
