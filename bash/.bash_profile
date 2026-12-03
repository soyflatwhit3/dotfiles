# /etc/skel/.bash_profile

# This file is sourced by bash for login shells.  The following line
# runs your .bashrc and is recommended by the bash info pages.

# Import systemd user environment variables for non-systemd login paths (e.g. raw TTY)
if [ -d ~/.config/environment.d ]; then
    set -a
    for conf in ~/.config/environment.d/*.conf; do
        [ -r "$conf" ] && . "$conf"
    done
    set +a
fi


if [[ -f ~/.bashrc ]] ; then
	. ~/.bashrc
fi
