kanata --cfg $HOME/.dots/kanata.kbd &
xsetroot -solid black
export GTK_THEME=Adwaita:dark
export WALLP="$(fd -tf . "$HOME/.dots/bg/"  | shuf --head-count 1)"
# export WALLP_S="$(fd -tf . "$HOME/bg_s/"  | shuf --head-count 1)"
ffmpeg -y -i "$WALLP" -vf "scale='min(500,iw)':'min(500,ih)':force_original_aspect_ratio=decrease" -q:v 2 "$HOME/.wallp.jpg"
feh --bg-max "$WALLP" &
exec pipewire &
# pactl set-sink-volume @DEFAULT_SINK@ 90% 70%
exec dwm
