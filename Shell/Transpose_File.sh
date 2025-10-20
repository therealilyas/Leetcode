# Read from the file file.txt and print its transposed content to stdout.

#Soution 1:
# perl -lane 'for $i (0..$#F) { push @{$a[$i]}, $F[$i] } END { print "@$_" for @a }' file.txt

#Solution 2:
awk '{
	if(NR==1)
		for (x = 1; x <= NF; x++)
			col[x] = $x
	else
		for (x = 1; x <= NF; x++)
			col[x] = col[x]" "$x
}
END {
	for (x = 1; x <= NF; x++) {
		printf("%s\n", col[x])
	}
}' file.txt