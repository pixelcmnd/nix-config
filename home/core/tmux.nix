{ pkgs, ... }:
{
  programs.tmux = {
    enable = true;

    baseIndex = 1;
    keyMode = "vi";
    mouse = true;
    prefix = "C-a";
    escapeTime = 0;
    historyLimit = 50000;
    clock24 = true;
    aggressiveResize = true;
    focusEvents = true;
    terminal = "tmux-256color";
    newSession = true;

    extraConfig = ''
      # --- indexing / numbering ---
      set -g pane-base-index 1
      set -g renumber-windows on

      # --- terminal ---
      set -as terminal-overrides ",*:RGB"  # truecolor
      set -g set-clipboard on
      set -g allow-rename off
      set -g detach-on-destroy off         # closing a session jumps to another one
      setw -g automatic-rename on
      set -g automatic-rename-format "#{b:pane_current_path}"

      # --- keys: prefix based ---
      bind r source-file ~/.config/tmux/tmux.conf \; display "reloaded"
      bind | split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"
      bind c new-window -c "#{pane_current_path}"
      bind x kill-pane
      bind z resize-pane -Z

      bind h select-pane -L
      bind j select-pane -D
      bind k select-pane -U
      bind l select-pane -R
      bind -r H resize-pane -L 5
      bind -r J resize-pane -D 5
      bind -r K resize-pane -U 5
      bind -r L resize-pane -R 5

      bind -T copy-mode-vi v send -X begin-selection
      bind -T copy-mode-vi y send -X copy-selection-and-cancel

      # --- session manager ---
      # prefix+s : built-in tree of sessions/windows (default)
      # prefix+f : fuzzy session switcher in a popup
      # prefix+N : create a named session
      # prefix+D : detach
      bind f display-popup -E -w 50% -h 40% -T " sessions " \
        "tmux list-sessions -F '#S' | ${pkgs.fzf}/bin/fzf --reverse --prompt='session> ' | xargs -r tmux switch-client -t"
      bind N command-prompt -p "new session name:" "new-session -d -s '%%' ; switch-client -t '%%'"
      bind D detach-client
      bind '$' command-prompt -I "#S" "rename-session '%%'"

      # --- keys: no prefix (zellij-style, Alt based) ----------------------
      bind -n M-h select-pane -L
      bind -n M-j select-pane -D
      bind -n M-k select-pane -U
      bind -n M-l select-pane -R
      bind -n M-H resize-pane -L 5
      bind -n M-J resize-pane -D 5
      bind -n M-K resize-pane -U 5
      bind -n M-L resize-pane -R 5
      bind -n M-n split-window -h -c "#{pane_current_path}"
      bind -n M-N split-window -v -c "#{pane_current_path}"
      bind -n M-t new-window -c "#{pane_current_path}"
      bind -n M-w kill-pane
      bind -n M-f resize-pane -Z
      bind -n M-, previous-window
      bind -n M-. next-window
      bind -n M-s choose-tree -Zs
      bind -n M-1 select-window -t 1
      bind -n M-2 select-window -t 2
      bind -n M-3 select-window -t 3
      bind -n M-4 select-window -t 4
      bind -n M-5 select-window -t 5
      bind -n M-6 select-window -t 6
      bind -n M-7 select-window -t 7
      bind -n M-8 select-window -t 8
      bind -n M-9 select-window -t 9

      # --- gruvbox dark -----------------------------------------------------
      # bg0 #282828  bg1 #3c3836  bg2 #504945  fg #ebdbb2  gray #928374
      # yellow #d79921  orange #fe8019  aqua #689d6a  red #fb4934
      set -g status on
      set -g status-position top           # tab bar on top, like zellij
      set -g status-interval 5
      set -g status-justify left
      set -g status-style "bg=#282828,fg=#ebdbb2"

      set -g status-left-length 40
      set -g status-left "#[bg=#d79921,fg=#282828,bold] #{?client_prefix,PREFIX,#S} #[bg=#282828] "

      set -g window-status-format "#[bg=#3c3836,fg=#a89984] #I #W "
      set -g window-status-current-format "#[bg=#fabd2f,fg=#282828,bold] #I #W#{?window_zoomed_flag, 󰁌,} "
      set -g window-status-separator ""
      set -g window-status-activity-style "bg=#282828,fg=#fe8019"
      set -g window-status-bell-style "bg=#fb4934,fg=#282828"

      set -g status-right-length 60
      set -g status-right "#[bg=#3c3836,fg=#ebdbb2] #h #[bg=#504945,fg=#ebdbb2] %H:%M "

      set -g pane-border-style "fg=#504945"
      set -g pane-active-border-style "fg=#d79921"
      set -g message-style "bg=#3c3836,fg=#fabd2f"
      set -g message-command-style "bg=#3c3836,fg=#fabd2f"
      set -g mode-style "bg=#d79921,fg=#282828"
      set -g popup-border-style "fg=#d79921"
      set -g display-panes-active-colour "#fabd2f"
      set -g display-panes-colour "#504945"
      setw -g clock-mode-colour "#d79921"
    '';
  };
}
