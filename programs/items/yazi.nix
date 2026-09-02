{ pkgs, ... }:
{
  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
    shellWrapperName = "y";

    keymap = {
      mgr = {
        prepend_keymap = [

          {
            on = "!";
            for = "unix";
            run = ''shell "$SHELL" --block'';
            desc = "Open $SHELL here";
          }
          {
            on = "y";
            run = [
              ''shell -- for path in %s; do echo "file://$path"; done | wl-copy -t text/uri-list''
              "yank"
            ];
          }

          {
            on = [ "g" "r" ];
            run = ''shell -- ya emit cd "$(git rev-parse --show-toplevel)"'';

          }
        ];
      };
    };

    settings = {

      /*opener = {
        edit = [
          {
            run = "nvim $@";
            block = true;
          }
        ];
      };*/
    };

    initLua = ''
      require("zoxide"):setup {
        update_db = true,
      }
    '';
  };
}
