#!/bin/bash

if obs-cmd recording status-active >/dev/null 2>&1; then
    echo "<span foreground='#bf616a'>● </span>""<span foreground='#afb9cf'>REC</span>"
else
    echo "<span foreground='#afb9cf'>○ REC</span>"
fi
