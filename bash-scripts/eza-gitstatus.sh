eza-gitstatus() {
  # TODO: Hyperlinks doesnt work if I want to color the files, maybe I'll solve another day
  local green="\033[1;32m"
  local yellow="\033[1;33m"
  local blue="\033[1;34m"
  local red="\033[1;31m"
  local reset="\033[0m"
  local branch=$(git branch --show-current 2>/dev/null)
  if [ -n "$branch" ]; then
    local status=""
    local upstream=$(git rev-parse --abbrev-ref @{upstream} 2>/dev/null)
    if [ -n "$upstream" ]; then
      local ahead=$(git rev-list --count HEAD..@{upstream} 2>/dev/null)
      local behind=$(git rev-list --count @{upstream}..HEAD 2>/dev/null)
      if [ "$ahead" -gt 0 ] && [ "$behind" -gt 0 ]; then
        status=" (ahead of ${red}$upstream${reset} by $ahead and behind by $behind)"
      elif [ "$ahead" -gt 0 ]; then
        status=" (ahead of ${red}$upstream${reset} by $ahead)"
      elif [ "$behind" -gt 0 ]; then
        status=" (behind ${red}$upstream${reset} by $behind)"
      else
        status=" (synced with ${red}$upstream${reset})"
      fi
    fi
    echo -e "branch: ${green}$branch${reset}$status"
  fi

  local staged=$(git diff --name-only --cached --diff-filter=d 2>/dev/null)

  if [ -n "$staged" ]; then
    # echo -e "${green}staged${reset}"
    for file in $staged; do
      echo -e "${green}+ ${green}$(eza --icons=always --color=never "$file")"
    done
  fi

  local modified=$(git diff --name-only --diff-filter=d 2>/dev/null)

  if [ -n "$modified" ]; then
    # echo -e "${yellow}modified${reset}"
    for file in $modified; do
      echo -e "${yellow}M ${yellow}$(eza --icons=always --color=never "$file")"
    done
  fi

  local untracked=$(git ls-files --others --exclude-standard 2>/dev/null)

  if [ -n "$untracked" ]; then
    # echo -e "${blue}untracked${reset}"
    for file in $untracked; do
      echo -e "${blue}? ${blue}$(eza --icons=always --color=never "$file")"
    done
  fi

  if [ -z "$staged" ] && [ -z "$modified" ] && [ -z "$untracked" ]; then
    echo -e "✨ clean state"
  fi
}
