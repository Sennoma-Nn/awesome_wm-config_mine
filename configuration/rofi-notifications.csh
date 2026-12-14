#!/usr/bin/env -S tcsh -f

unset cdpath
set script_dir = `dirname "$0"`
cd "$script_dir/.."
if ( $status != 0 ) then
    exit 1
endif
set base = `pwd`

if ( $?TMPDIR ) then
    if ( "$TMPDIR" != "" ) then
        set theme_dir = "$TMPDIR"
    else
        set theme_dir = "/tmp"
    endif
else
    set theme_dir = "/tmp"
endif

set theme = "$theme_dir/awesome-rofi-notifications-$USER.rasi"

luajit "$base/configuration/rofi-theme.lua" "$base" > "$theme"
if ( $status != 0 ) then
    rm -f "$theme"
    exit 1
endif

rofi -dmenu -i -p " " -input "$1" -no-custom -sync -theme "$theme" -theme-str 'entry { placeholder: "Search notifications..."; } listview { columns: 1; lines: 10; dynamic: true; fixed-columns: false; } element { orientation: horizontal; } element-icon { size: 0px; } element-text { horizontal-align: 0; vertical-align: 0.5; }'
set rc = $status

rm -f "$theme"
exit $rc
