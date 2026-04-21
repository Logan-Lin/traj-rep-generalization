.PHONY: all clean

all:
	latexmk -pdf -bibtex -output-directory=out -interaction=nonstopmode -shell-escape  main.tex

clean:
	rm -rf out
