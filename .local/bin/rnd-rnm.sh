#rnd-rnm.sh [file-type]
#TODO
#default select file
#flag for all files in dir
#flag for input file type
#flag for output file type (else use same as input)

for file in *.$1; do
	new="$(mktemp XXXXXXXX.$1)"
	mv -f -- "$file" "$new"
done
