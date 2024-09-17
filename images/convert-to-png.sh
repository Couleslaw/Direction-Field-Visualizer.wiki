#!/bin/sh
set -eu    # posix doesn't have set -o pipefail

prog="$( basename -s .sh -- "$0")"

usage() {
    cat << EOF
Usage: $prog [-o DIR] [-d DENSITY] FILE...
       $prog -h

Converts all SVG FILEs to PNG files with the given DENSITY if specified.
The PNG files will be placed to DIR or . if no DIR is specified. 

  -o DIR      Output dir
  -d DENSITY  Use this density
  -h          Print this message and exit
  -v          Be verbose
EOF
}


while getopts "o:d:hv" opt; do
    case $opt in 
    d) density="$OPTARG";;
    o) dir="$OPTARG";;
    h) usage; exit;;
    v) set -x;; 
    *) usage >&2; exit 1;;
    esac
done

shift $(( OPTIND - 1))  # OPTIND = index optiony na ktery se to zastavilo

dir="${dir:-.}"
density="${density:-200}"

for x; do
	if ! [[ "$x" == *.svg ]]; then
		echo "Skipping $x, not an SVG file."
		continue
	fi

	echo "Converting $x..."
	base=$( basename -s .svg $x )
	magick -density $density "$x" "${dir}/${base}.png"
done
