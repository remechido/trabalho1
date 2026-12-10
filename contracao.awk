{
    palavra = $1
    abrev = tolower(palavra)
    gsub(/[aeiouáàâãéêíóôõúü]/, "", abrev)
    if (length(abrev) >= 2 && length(abrev) < length(palavra) && !usada[abrev]) {
        usada[abrev] = 1
        print abrev "\t" palavra
    }
}
