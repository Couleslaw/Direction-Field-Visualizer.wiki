#!/bin/sh
set -eu    # posix doesn't have set -o pipefail

prog="$( basename -s .sh -- "$0")"

usage() {
    cat << EOF
Usage: $prog [-o DIR] FILE...
       $prog -h

Converts all SVG FILEs to PNG files with the given DENSITY if specified.
The PNG files will be placed to DIR 

  -o DIR      Output dir
  -h          Print this message and exit
  -v          Be verbose
EOF
}


while getopts "o:hv" opt; do
    case $opt in 
    o) dir="$OPTARG";;
    h) usage; exit;;
    v) set -x;; 
    *) usage >&2; exit 1;;
    esac
done

shift $(( OPTIND - 1))  # OPTIND = index optiony na ktery se to zastavilo
dir="${dir:-.}"

for x; do
	if ! [[ "$x" == *.svg ]]; then
		echo "Skipping $x, not an SVG file."
		continue
	fi

	echo "Converting $x to wallpaper..."
	base=$( basename -s .svg $x )
	magick -density 400 "$x" "${dir}/${base}.png"
	mogrify -gravity NorthEast -crop 3764x2497+43+43 "${dir}/${base}.png"  # x=43/73 y=43/53 ruzne
done
