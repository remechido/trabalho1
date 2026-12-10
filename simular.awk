NR == FNR {
    abrev[$2] = $1
    next
}
{
    linha = tolower($0)
    n = split(linha, palavras, /[^[:alpha:]]+/)
    for (i = 1; i <= n; i++) {
        p = palavras[i]
        if (p != "") {
            total_palavras++
            chars_orig += length(p)
            if (p in abrev) {
                substituidas++
                chars_abrev += length(abrev[p])
            } else {
                chars_abrev += length(p)
            }
        }
    }
}
END {
    poupanca = chars_orig - chars_abrev
    perc = (chars_orig > 0) ? (poupanca / chars_orig) * 100 : 0
    printf "Palavras totais: %d | Abreviadas: %d (%.2f%%) | Chars orig: %d | Chars c/ abrev: %d | Poupança: %d (%.2f%%)\n",
           total_palavras, substituidas, (substituidas/total_palavras)*100, chars_orig, chars_abrev, poupanca, perc
}
