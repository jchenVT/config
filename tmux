# set tmux use zsh
set-option -g default-shell /bin/zsh
#set the colors right
setw -g xterm-keys on
set -g default-terminal "xterm-256color"

#switch to ctrl-a for key
unbind C-b
set-option -g prefix C-a
bind-key C-a send-prefix

#incresae the display buffer
set -g history-limit 1000
#move between panes with vim like bindings
bind -r h select-pane -L
bind -r j select-pane -D
bind -r k select-pane -U
bind -r l select-pane -R
# vim-like pane resizing  
bind -r C-k resize-pane -U
bind -r C-j resize-pane -D
bind -r C-h resize-pane -L
bind -r C-l resize-pane -R

#vim bindings for copy mode
bind-key v copy-mode
set-window-option -g mode-keys vi
bind-key -T copy-mode-vi 'v' send -X begin-selection
#bind-key -T copy-mode-vi 'y' send -X copy-selection-and-cancel
bind -T copy-mode-vi y send-keys -X copy-pipe-and-cancel 'xclip -in -selection clipboard'


# true colour + focus events (ghostty)
set -as terminal-features ',xterm-ghostty:RGB'
set -g focus-events on

# source tmux colors: follow the terminal's light/dark theme.
# Ghostty reports theme changes (mode 2031) when KDE switches day/night.
set -g theme detect
set-hook -g client-light-theme 'source-file ~/repos/config/tmuxlight.conf'
set-hook -g client-dark-theme  'source-file ~/repos/config/tmuxdark.conf'
# initial pick at startup/reload, from the desktop portal (1 = dark)
if-shell 'busctl --user call org.freedesktop.portal.Desktop /org/freedesktop/portal/desktop org.freedesktop.portal.Settings ReadOne ss org.freedesktop.appearance color-scheme 2>/dev/null | grep -q " 1$"' \
  'source-file ~/repos/config/tmuxdark.conf' \
  'source-file ~/repos/config/tmuxlight.conf'
