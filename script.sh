#!/bin/bash
read -p "Numele Fisierului:" filename

if [ ! -f "$filename" ]; then
	echo "Nu exista $filename"
	exit -1
fi

continut=$(cat "$filename")

continut=$(echo "$continut" | sed 's/>\(.\)/>\n\1/g' | sed 's/\(.\)<\//\1\n<\//g' | sed 's/^ *//')





echo "$continut" | while IFS= read -r linie;do
	echo "$linie" 
done
