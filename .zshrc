export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="robbyrussell"

plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

# My Alias 
alias conf="nano ~/.zshrc"
alias src="source ~/.zshrc"
alias cl="clear"
alias c="cd /mnt/c/Users/muham/Downloads"
alias d="cd /mnt/d/"
alias ctf="cd /mnt/d/ctf"
alias py="python3"
alias ipy="ipython3"
alias pyex="python3 /mnt/d/ctf/helper/pyinstxtractor.py"
alias dump="python3 /mnt/d/ctf/helper/CTFDump.py"
alias flag="python3 /mnt/d/ctf/helper/flagmaker.py"
alias pngbf="python3 /mnt/d/ctf/helper/png_dimensions_bruteforce.py"
alias cm="python3 /mnt/d/ctf/helper/commit_helper.py"
alias bat="batcat"
alias bsp="pip install --break-system-packages"
alias stegsolve="java -jar /mnt/d/ctf/helper/stegsolve.jar"
alias cldocker='[ "$(docker ps -aq)" ] && docker rm -f $(docker ps -aq); [ "$(docker images -aq)" ] && docker rmi -f $(docker images -aq); [ "$(docker volume ls -q)" ] && docker volume rm $(docker volume ls -q); docker system prune -a -f'

function mc() {
  mkdir -p "$1" && cd "$1"
}

function get() {
if [ -z "$1" ]; then
  echo "Usage: $0 <url>"
  exit 1
fi

URL="$1"
MODIFIED_URL=$(echo "$URL" | sed 's/blob/raw/g')

wget "$MODIFIED_URL"
}