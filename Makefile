all: main.pdf

main.pdf: *.tex *.bib sections/*.tex
	pdflatex main
	bibtex main
	pdflatex main
	pdflatex main

clean:
	rm *.pdf *.bbl *.blg *.log *.aux *.brf *.lbl *.bak *.out
