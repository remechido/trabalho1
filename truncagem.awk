NR == FNR {
    palavras[NR] = $1
    total = NR
    next
}

{
    p = $1
    tam = length(p)
    escolhida = ""

    for (k = 1; k < tam; k++) {
        pref = substr(p, 1, k)
        colisao = 0

        for (i = 1; i <= total; i++) {
            outra = palavras[i]
            if (outra != p && substr(outra, 1, k) == pref) {
                colisao = 1
                break
            }
        }

        if (!colisao) {
            escolhida = pref
            break
        }
    }

    if (escolhida != "" && !usada[escolhida]) {
        usada[escolhida] = 1
        print p "\t" escolhida
    }
}
