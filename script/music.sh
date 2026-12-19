#!/usr/bin/env bash

choose="$({
            echo "download"
            fd -tf . "$HOME/music/"
            } | dmenu -b -i -l 15 \
                      -p  'music:'  \
                      -nb '#0d0401' \
                      -nf '#ebdbb2' \
                      -sb '#403833' \
                      -sf '#ebdbb2' )"

[[ -z $choose ]] && exit

if [[ $choose == "download" ]]; then
    link="$(xclip -selection clipboard -o)"
    link_cleaned="${link%%&list*}"
    echo "${link_cleaned}"
    name="$(echo "" | dmenu -b -i -l 15 \
                            -p  "name:"   \
                            -nb '#0d0401' \
                            -nf '#ebdbb2' \
                            -sb '#403833' \
                            -sf '#ebdbb2' )"

    cd "$HOME/music" || exit
    if [[ -z $name ]]; then
        yt-dlp -f ba "$link_cleaned"
    else
        yt-dlp -f ba "$link_cleaned" -o "$name.webm"
    fi

    status=$?
    if [ "$status" -ne 0 ]; then
        echo "yt-dlp failed with exit code: $status" | dmenu -b -i -l 15 \
                                                             -p  'Error'   \
                                                             -nb '#0d0401' \
                                                             -nf '#ebdbb2' \
                                                             -sb '#403833' \
                                                             -sf '#ebdbb2'
    else
        echo "$name -> $link" >> "$HOME/music.txt"
        echo "done" | dmenu -b -i -l 15 \
                            -p  'Ok'    \
                            -nb '#0d0401' \
                            -nf '#ebdbb2' \
                            -sb '#403833' \
                            -sf '#ebdbb2'
    fi

else
    pkill ffplay &>/dev/null
    ffplay  \
        -loop 0   \
        -loglevel quiet \
        "$choose" \
        &> /dev/null
fi
