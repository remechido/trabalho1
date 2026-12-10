{
    palavra = $1
    tam = length(palavra)
    if (tam >= 5) {
        prim = substr(palavra, 1, 1)
        meio = substr(palavra, 2, tam - 2)
        ult = substr(palavra, tam, 1)
        gsub(/[aeiouáàâãéêíóôõúü]/, "", meio)
        abrev = prim meio ult
        if (length(abrev) >= 3 && length(abrev) < tam && !usada[abrev]) {
            usada[abrev] = 1
            print palavra "\t" abrev
        }
    }
}
