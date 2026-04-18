TEX = pdflatex
BIB = bibtex
SRC = main
OUTDIR = out

FLAGS = -output-directory=$(OUTDIR) -interaction=nonstopmode

.PHONY: all clean

all: $(OUTDIR)/$(SRC).pdf

SOURCES := $(shell git ls-files)

$(OUTDIR)/$(SRC).pdf: $(SOURCES)
	mkdir -p $(OUTDIR)
	$(TEX) $(FLAGS) $(SRC)
	cp references.bib $(OUTDIR)/
	cd $(OUTDIR) && $(BIB) $(SRC) || true
	$(TEX) $(FLAGS) $(SRC)
	$(TEX) $(FLAGS) $(SRC)

clean:
	rm -rf $(OUTDIR)
