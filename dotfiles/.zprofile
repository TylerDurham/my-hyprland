#
# ~/.zprofile
#

# Start Hyprland via UWSM when logging in on tty1 (getty autologin, see
# install.d/arch/81-autologin.sh). Other TTYs stay plain shells.
if [[ -z $WAYLAND_DISPLAY && $(tty) == /dev/tty1 ]] && uwsm check may-start; then
    exec uwsm start -e -D Hyprland hyprland.desktop
fi
