# Beri satu baris kosong antara hasil perintah dan prompt berikutnya, tapi tidak
# di baris paling atas jendela. Pasangannya add_newline = false di starship.toml.
_prompt_gap() {
  [[ -n ${_prompt_shown:-} ]] && echo
  _prompt_shown=1
}
starship_precmd_user_func="_prompt_gap"
clear() {
  command clear "$@"
  unset _prompt_shown
}
