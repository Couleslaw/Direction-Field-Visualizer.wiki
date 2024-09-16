#!/bin/bash

for x; do
	echo "Converting $x..."
	base=$( basename -s .svg $x )
	magick $x ${base}.png
done
