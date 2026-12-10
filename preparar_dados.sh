shuf --random-source=<(yes 42) frasesPublico10000.txt > baralhado.txt


head -n 8000 baralhado.txt > treino.txt
tail -n 2000 baralhado.txt > teste.txt


cat treino.txt | tr '[:upper:]' '[:lower:]' | tr -cs '[:alpha:]' '\n' | grep -v '^$' | sort | uniq > vocab_treino.txt


wc -l treino.txt teste.txt vocab_treino.txt
