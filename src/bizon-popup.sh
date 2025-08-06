#!/bin/bash

# This script displays a persistent pop-up dialog on Ubuntu and centers it.

NOTION_URL="https://bizonbizon.notion.site/Bizon-remote-control-2470d419e5928023bd99cba684cda997?source=copy_link"
ICON_PATH="/usr/share/icons/bizon_download_icon.png"
WINDOW_TITLE="Bizon Remote Control"

# Launch Zenity in the background
zenity --question \
       --title="$WINDOW_TITLE" \
       --window-icon="$ICON_PATH" \
       --text="<span size='large'><b>Control your Bizon Workstation from your phone!</b></span>\n\nClick the button below to learn how." \
       --ok-label="Show Me How" \
       --cancel-label="Not Now" \
       --width=400 &

# Get the Process ID (PID) of the last background command (zenity)
zenity_pid=$!

# Give the window a moment to appear, then find its ID using the PID.
# We use --sync to wait until a window with the correct PID is found.
window_id=$(xdotool search --sync --pid $zenity_pid)

# Get screen dimensions
screen_width=$(xdotool getdisplaygeometry | cut -d' ' -f1)
screen_height=$(xdotool getdisplaygeometry | cut -d' ' -f2)

# Get window dimensions
window_width=$(xdotool getwindowgeometry $window_id | grep Geometry | cut -d' ' -f2 | cut -d'x' -f1)
window_height=$(xdotool getwindowgeometry $window_id | grep Geometry | cut -d' ' -f2 | cut -d'x' -f2)

# Calculate the centered position
pos_x=$(( (screen_width - window_width) / 2 ))
pos_y=$(( (screen_height - window_height) / 2 ))

# Move the window to the calculated position
xdotool windowmove $window_id $pos_x $pos_y

# Wait for the zenity process to finish (user clicks a button)
wait $zenity_pid
exit_code=$?

# Check if the user clicked "Show Me How" (exit code 0)
if [ $exit_code = 0 ]; then
    # Open the link in the default web browser.
    xdg-open "$NOTION_URL"
fi
