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

set theme = "$theme_dir/awesome-rofi-$USER.rasi"

luajit "$base/configuration/rofi-theme.lua" "$base" > "$theme"
if ( $status != 0 ) then
    rm -f "$theme"
    exit 1
endif

rofi -show "$1" -theme "$theme" -theme-str 'listview { columns: 6; flow: horizontal; }'
set rc = $status

rm -f "$theme"
exit $rc
