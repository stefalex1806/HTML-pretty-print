#!/bin/bash
if [[ "$1" == "--help" || "$1" == "-h" ]]; then
	echo "HTML Pretty Printer"
	echo ""
    echo "Utilizare:"
    echo "  ./script.sh [--help|-h]"
    echo "  ./script.sh [output_file]"
    echo ""
    echo "Optiuni:"
    echo "  --help, -h                     # Afiseaza acest mesaj de ajutor"
    echo "  output_file                    # (optional) Salveaza HTML-ul formatat in acest fisier"
    echo "                                 # Daca nu este specificat, modifica fisierul original"
    echo ""
    echo "EXEMPLE:"
    echo "  ./script.sh --help             # Afiseaza acest mesaj"
    echo "  ./script.sh                    # Ruleaza normal, modifica originalul"
    echo "  ./script.sh formatted.html     # Salveaza in formatted.html"
    echo ""
    exit 0
fi

echo "Introduceti numele fisierului HTML pe care doriti sa-l procesati:"
read -p "Numele Fisierului:" filename

if [ ! -f "$filename" ]; then
	echo "Fisierul $filename nu exista, puteti folosi optiunea --help sau -h pentru ajutor"
	exit -1
fi

continut=$(cat "$filename")

continut=$(echo "$continut" | sed 's/>\(.\)/>\n\1/g' | sed 's/\(.\)<\//\1\n<\//g' | sed 's/^ *//' | awk '
/^<\// && !/^<\/(b|i|strong|em|span|a|small|u|mark)>/ { indent--; if (indent < 0) indent = 0 }
{ for (i = 0; i < indent; i++) printf "   "; print }
/^<[^/!?]/ && !/^<!/ && !/^<(br|img|hr|input|meta|link|base|area|col|embed|source|track|wbr)/ { indent++ }
')

if [ -n "$1" ]; then
    echo "$continut" > "$1"
    echo "Formatarile au fost adaugate in: $1"
else
    touch file.tmp
	echo "$continut" > file.tmp
	cp file.tmp "$filename"
	rm file.tmp
	echo "Fisierul $filename a fost formatat."
fi

