#!/usr/bin/env bash
set -e

mkdir -p ~/.config/terminator

cat > ~/.config/terminator/claudes-config <<'CONFIG'
[global_config]
  suppress_multiple_term_dialog = True

[profiles]
  [[default]]
    scrollback_infinite = True

[keybindings]

[layouts]
  [[claudes]]
    [[[window0]]]
      type = Window
      parent = ""
    [[[split1]]]
      type = VPaned
      parent = window0
    [[[split2]]]
      type = HPaned
      parent = split1
    [[[split3]]]
      type = HPaned
      parent = split1
    [[[terminal1]]]
      type = Terminal
      parent = split2
      profile = default
      command = bash -lc 'cd /home/oleksii/Projects/temenb/tic-tac-toe/infra && exec claude'
    [[[terminal2]]]
      type = Terminal
      parent = split2
      profile = default
      command = bash -lc 'cd /home/oleksii/Projects/temenb/dodgepoint/infra && exec claude'
    [[[terminal3]]]
      type = Terminal
      parent = split3
      profile = default
      command = bash -lc 'ssh -t 192.168.31.114 "cd /home/oleksii/Projects/temenb/tic-tac-toe/infra && exec claude"'
    [[[terminal4]]]
      type = Terminal
      parent = split3
      profile = default
      command = bash -lc 'ssh -t 192.168.31.175 "cd /home/oleksii/Projects/temenb/platform/infra && exec claude"'
CONFIG

chmod +x ~/start-claudes.sh
terminator -g ~/.config/terminator/claudes-config -l claudes -m
