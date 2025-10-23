
all: proposal.pdf references.pdf

proposal.pdf: main.pdf
	gs -sDEVICE=pdfwrite -dNOPAUSE -dBATCH -dSAFER -dFirstPage=1 -dLastPage=5 -sOutputFile=proposal.pdf main.pdf

references.pdf: main.pdf
	gs -sDEVICE=pdfwrite -dNOPAUSE -dBATCH -dSAFER -dFirstPage=6 -dLastPage=6 -sOutputFile=references.pdf main.pdf

main.pdf: main.tex sections/*.tex references.bib
	pdflatex main.tex
	bibtex main
	pdflatex main.tex
	pdflatex main.tex

clean:
	rm -f proposal.pdf references.pdf main.pdf main.aux main.bbl main.blg main.log
