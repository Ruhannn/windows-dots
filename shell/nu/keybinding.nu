$env.config.edit_mode = "emacs"


$env.config.keybindings ++= [
  {
    name: forward_word
    modifier: control
    keycode: right
    mode: emacs
    event: {
      until: [
        { send: historyhintwordcomplete }
        { edit: movewordrightstart }
      ]
    }
  }
   # sudo toggle on Alt+S
  {
    name: sudo_toggle,
    modifier: alt,
    keycode: char_s,
    mode: [emacs vi_normal vi_insert]
    event: { send: executehostcommand, cmd: "sudo-toggle" }
  }
  {
      name: clear_screen_reset_prompt_gap
      modifier: control
      keycode: char_l
      mode: [emacs vi_normal vi_insert vi_visual helix_normal helix_select helix_insert]
      event: {
          send: executehostcommand
          cmd: '$env.PROMPT_GAP = ""; clear'
      }
  }
  # {
  #   name: atuin_ctrl_h
  #   modifier: control
  #   keycode: char_h
  #   mode: [emacs]
  #   event: { send: executehostcommand cmd: (_atuin_search_cmd) }
  # }
]
