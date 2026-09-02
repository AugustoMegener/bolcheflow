{pkgs, ...}: 
{
  programs.tmux = {
    enable = true;
    plugins = with pkgs.tmuxPlugins; [
      sensible
      yank
      { plugin = resurrect; extraConfig = ''
        set -g @resurrect-strategy-nvim 'session' 
      ''; }
      { plugin = continuum; extraConfig = ''set -g @continuum-restore 'off'
      ''; }
    ];

    extraConfig = ''
      set -gq allow-passthrough on 
      setw -g mode-keys vi
      
      set -g base-index 1
      set -g renumber-windows on

      unbind C-b
      set -g prefix M-Space
      bind M-Space send-prefix
    '';
  };
}
