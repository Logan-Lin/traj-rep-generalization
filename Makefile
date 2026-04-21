.PHONY: all clean

all:
	latexmk -pdf -bibtex -output-directory=out -interaction=nonstopmode -shell-escape main.tex
	latexmk -pdf -bibtex -output-directory=out -interaction=nonstopmode -shell-escape presentation.tex

clean:
	rm -rf out
