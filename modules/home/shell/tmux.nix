{ config, lib, pkgs, ... }: {
  options.kappeh.shell.tmux.enable = lib.mkEnableOption "Enable tmux";

  config.programs.tmux = lib.mkIf config.kappeh.shell.tmux.enable {
    enable = true;

    baseIndex = 1;
    clock24 = true;
    disableConfirmationPrompt = true;
    focusEvents = true;
    historyLimit = 10000;
    keyMode = "vi";
    mouse = true;
    newSession = true;
    shell = "${pkgs.zsh}/bin/zsh";
    shortcut = "SPACE";
    terminal = "screen-256color";

    extraConfig = with config.lib.stylix.colors; ''
      # General
      #
      # Prefix + r reloads the config
      bind r source-file ~/.config/tmux/tmux.conf \; display-message "config reloaded"
      #
      # Renumber windows when one is closed (no gaps such as 1 2 4)
      set -g renumber-windows on
      #
      # Mark windows with new output on status line
      set -g monitor-activity on

      # Panes and Windows
      #
      # Prefix + | splits left/right
      bind | split-window -h -c "#{pane_current_path}"
      # Prefix + - splits top/bottom
      bind - split-window -v -c "#{pane_current_path}"
      #
      # Prefix + h/j/k/l moves between panes
      bind h select-pane -L
      bind j select-pane -D
      bind k select-pane -U
      bind l select-pane -R
      #
      # Prefix + H/J/K/L resizes the pane by 5 cells
      bind -r H resize-pane -L 5
      bind -r J resize-pane -D 5
      bind -r K resize-pane -U 5
      bind -r L resize-pane -R 5
      #
      # New windows open in the current directory
      bind c new-window -c "#{pane_current_path}"

      # Status Line
      #
      # Status line at the bottom of the screen
      set -g status-position bottom
      #
      # Redraw the status line every second (default 15)
      set -g status-interval 1
      #
      # Status line colors
      set -g status-style "bg=#${base01},fg=#${base05}"
      setw -g window-status-style "bg=#${base02},fg=#${base05}"
      setw -g window-status-current-style "bg=#${base0D},fg=#${base01}"
      setw -g window-status-activity-style "bg=#${base08},fg=#${base01}"
      setw -g window-status-format " #I #W "
      setw -g window-status-current-format " #I #W "
      setw -g window-status-separator ""
      #
      # Left: session name
      set -g status-left "#[bg=#${base0D},fg=#${base01}] #S | #H #[default]"
      # Left: max length
      set -g status-left-length 50
      #
      # Right: host name and time
      set -g status-right "#[bg=#${base0D},fg=#${base01}] %Y-%m-%d %H:%M:%S #[default]"
      #
      # Justify window status using absolute center
      set -g status-justify absolute-centre

      # Pane Borders
      #
      # Use heavy borders
      setw -g pane-border-lines single
      #
      setw -g pane-active-border-style "fg=#${base0D}"

      # Terminal
      #
      # Extended keys, so programs can tell Ctrl+Shift and Ctrl+Enter apart
      set -s extended-keys on
      set -as terminal-features ",xterm*:extkeys"
      #
      # Allow passthrough escape sequences (images in yazi, kitty graphics)
      setw -g allow-passthrough on
      #
      # Let programs inside tmux set the clipboard with OSC 52, and send copies to your terminal's clipboard
      set -s set-clipboard on

      # Copy mode
      #
      # Enter with Prefix + n
      bind n copy-mode -eu
      #
      # Vim-like selection mode, v starts, Ctrl+v toggles block mode, y copies and exits
      bind -T copy-mode-vi v send-keys -X begin-selection
      bind -T copy-mode-vi C-v send-keys -X rectangle-toggle
      bind -T copy-mode-vi y send-keys -X copy-pipe-and-cancel

      # TODO
      # - Keybinds
      #   - Full screen pane in window
      #   - Move windows between sessions
      #   - Move panes between windows
      #   - Move panes around windows
      #   - Switch window layout
      #   - Rename windows
      #   - Rename sessions
      #   - Toggle show/hide status bar
      # - Default to master & stack layout
      # - Change hyprland keybind to enter tmux session when opening terminal
      # - Figure out how to style the session and window view
    '';
  };
}

