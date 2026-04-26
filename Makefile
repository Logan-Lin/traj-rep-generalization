.PHONY: all clean main slides slides-wonote

all: main slides

main:
	latexmk -pdf -bibtex -output-directory=out -interaction=nonstopmode -shell-escape main.tex

slides:
	latexmk -pdf -bibtex -output-directory=out -interaction=nonstopmode -shell-escape slides.tex

slides-wonote:
	latexmk -pdf -bibtex -shell-escape -interaction=nonstopmode -output-directory="./out/slides-wonote" -usepretex='\def\hidenotes{}' -f slides.tex


clean:
	rm -rf out
