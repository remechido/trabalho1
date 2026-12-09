{
	abrev = &1
	gsub(/aeiouáàâãéêíóôõúü]/, "", abrev)
	if (length(abrev) >= 2 && length(abrev) < length($1) && !usada[abrev]) {
	usada[abrev] = 1 
	print $1 "\t" abrev 
	}
}
