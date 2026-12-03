# /etc/skel/.bashrc
#
# This file is sourced by all *interactive* bash shells on startup,
# including some apparently interactive shells such as scp and rcp
# that can't tolerate any output.  So make sure this doesn't display
# anything or bad things will happen !


# Test for an interactive shell.  There is no need to set anything
# past this point for scp and rcp, and it's important to refrain from
# outputting anything in those cases.
if [[ $- != *i* ]] ; then
	# Shell is non-interactive.  Be done now!
	return
fi

# Per-TTY GPG agent binding
if [[ -t 0 ]]; then
    export GPG_TTY=$(tty)
fi


# Aliases
alias upall='ansible-playbook update_all.yaml -i inventory/inventory.yaml -K'
alias me="ssh me"
alias tmr='tmux -L systemd attach -t main'
alias ls="ls --color=auto"
alias 4red='awk '\''{print "    " $0}'\'''
alias google-chrome-stable="google-chrome-stable --gtk-version=4"
alias bat='upower -i /org/freedesktop/UPower/devices/battery_BAT0 | grep -E "state|to full|percentage"'
alias start_vpn='sudo systemctl start openvpn-client@client'
alias stop_vpn='sudo systemctl stop openvpn-client@client'
alias attach_drives='sudo mount /mnt/iscsi'
alias upwaybar='pgrep -x "waybar" > /dev/null || swaymsg exec waybar'
alias ollah="docker compose pull && docker compose up -d && docker image prune -f"

# Initialize Starship only on real interactive terminals
if [[ -t 0 ]] && [[ "$TERM" != "dumb" ]]; then
    eval "$(starship init bash)"
fi
