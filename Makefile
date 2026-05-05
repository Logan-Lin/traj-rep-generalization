all: main slides slides-note

main:
	latexmk -pdf -bibtex -output-directory=out -interaction=nonstopmode -shell-escape main.tex

slides:
	latexmk -pdf -bibtex -shell-escape -interaction=nonstopmode -output-directory=out -usepretex='\def\hidenotes{}' -f slides.tex

slides-note:
	latexmk -pdf -bibtex -shell-escape -interaction=nonstopmode -output-directory="./out/slides-note" -f slides.tex

clean:
	rm -rf out
