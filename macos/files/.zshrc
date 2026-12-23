# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH
clear;fastfetch
# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"
export EDITOR="/opt/homebrew/bin/nvim"
eval "$(/opt/homebrew/bin/brew shellenv)"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

function e() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
 ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(brew git)

source $ZSH/oh-my-zsh.sh
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh


# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
alias prev="open -a Preview"
alias fs="clear;fastfetch"
#alias e="yazi"
alias tr="cd $HOME/.Trash"
alias b="btop"
alias 64brew='arch -x86_64 /usr/local/bin/brew'
alias gdu='gdu-go'

# Download youtube videos as opus
#alias ytopus='yt-dlp -x --audio-format opus'
ytopus() {
    local target="$*"
    [[ "$target" =~ ^https?:// ]] || target="ytsearch:$target"

    yt-dlp \
        -f "bestaudio/best" \
        -x --audio-format opus --audio-quality 0 \
        --embed-metadata --embed-thumbnail \
        "$target"
}

ytmkv() {
    local target="$*"
    [[ "$target" =~ ^https?:// ]] || target="ytsearch:$target"

    yt-dlp \
        --sponsorblock-mark poi_highlight \
        --sponsorblock-remove sponsor \
        --write-auto-subs \
        --embed-thumbnail \
        --embed-metadata \
        -f "bv[height=1080]+ba/b[height=1080]" \
        --merge-output-format mkv \
        "$target"
}

ytplaylist() {
    yt-dlp \
        --yes-playlist \
        -f "bestaudio/best" \
        -x --audio-format opus --audio-quality 0 \
        --embed-metadata --embed-thumbnail \
        --download-archive ~/.yt-opus-archive.txt \
        -o "%(playlist_title)s/%(playlist_index)02d - %(title)s.%(ext)s" \
        "$@"
}


alias py3='python3'

alias spy3='sudo python3'

alias pyvenv='source $HOME/Documents/dev/python-arm/bin/activate'

alias gitupdate='git add . && git commit -m "Automated Git Update $(date "+%Y-%m-%d %H:%M:%S")" && git push'

alias m='rmpc'
alias n='nvim'

#alias sed='gsed'
alias nic='nicotine & disown'

screenrec() {
  local out="$HOME/Recordings/$(date '+%d/%m/%Y/%H:%M').mkv"
  mkdir -p "${out:h}" || return 1
  [[ -e $out ]] && { print -u2 "Already exists: $out"; return 1; }

  local vf="scale=1920:1080:force_original_aspect_ratio=decrease,pad=1920:1080:(ow-iw)/2:(oh-ih)/2,fps=60"
  local mix="amix=inputs=2:duration=longest:normalize=0,alimiter=limit=0.95"

  if [[ $OSTYPE == darwin* ]]; then
    # System audio comes from BlackHole; mic is the macOS default input
    ffmpeg \
      -thread_queue_size 1024 -f avfoundation -framerate 60 -capture_cursor 1 \
      -pixel_format nv12 -i "Capture screen 0:BlackHole 2ch" \
      -thread_queue_size 1024 -f avfoundation -i ":default" \
      -filter_complex "[0:v]${vf}[v];[0:a][1:a]${mix}[a]" \
      -map "[v]" -map "[a]" \
      -c:v h264_videotoolbox -b:v 12M -pix_fmt yuv420p \
      -c:a aac -b:a 192k "$out"

  elif [[ $XDG_SESSION_TYPE == wayland ]]; then
    gpu-screen-recorder -w portal -s 1920x1080 -f 60 \
      -a "default_output|default_input" -o "$out"

  else
    # X11 with PulseAudio or PipeWire (pipewire-pulse)
    local sink="$(pactl get-default-sink)"
    local mic="$(pactl get-default-source)"
    ffmpeg \
      -thread_queue_size 1024 -f x11grab -framerate 60 -i "$DISPLAY" \
      -thread_queue_size 1024 -f pulse -i "${sink}.monitor" \
      -thread_queue_size 1024 -f pulse -i "$mic" \
      -filter_complex "[0:v]${vf}[v];[1:a][2:a]${mix}[a]" \
      -map "[v]" -map "[a]" \
      -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p \
      -c:a aac -b:a 192k "$out"
  fi
}

alias rec='screenrec'

mpv() {
  # Check if first arg is a URL or file (passthrough to real mpv)
  if [[ $# -eq 0 ]] || [[ "$1" == http* ]] || [[ -f "$1" ]]; then
    command mpv "$@"
    return
  fi

  # Treat all args as a search query
  local query="$*"
  local search_url="https://www.youtube.com/results?search_query=$(python3 -c "import urllib.parse; print(urllib.parse.quote('${query}'))")"

  echo "Searching YouTube for: $query"

  # Extract the first video ID from search results
  local video_id
  video_id=$(curl -s "$search_url" \
    -H "User-Agent: Mozilla/5.0 (X11; Linux x86_64)" \
    | grep -o '"videoId":"[^"]*"' \
    | head -1 \
    | cut -d'"' -f4)

  if [[ -z "$video_id" ]]; then
    echo "Could not find a video for: $query"
    return 1
  fi

  local video_url="https://www.youtube.com/watch?v=$video_id"
  echo "Playing: $video_url"
  command mpv "$video_url"
}



# Created by `pipx` on 2025-12-13 06:27:29
export PATH="$PATH:/Users/macintosh/.local/bin"

# opencode
export PATH=/Users/macintosh/.opencode/bin:$PATH

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/macintosh/.lmstudio/bin"
# End of LM Studio CLI section

