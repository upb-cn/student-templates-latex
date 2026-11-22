LATEXMK = latexmk -pdf -interaction=nonstopmode -halt-on-error

# Template folders with their own copy of the class (see `make class`)
CLASS_DIRS = seminar thesis thesis-proposal

.PHONY: all seminar report review thesis thesis-proposal class clean

all: seminar thesis thesis-proposal

seminar: report review

# Every build first copies the class from the repository root (`make class`)
report: class
	cd seminar && $(LATEXMK) report.tex

review: class
	cd seminar && $(LATEXMK) review.tex

thesis: class
	cd thesis && $(LATEXMK) thesis.tex

thesis-proposal: class
	cd thesis-proposal && $(LATEXMK) thesis-proposal.tex

# The class is maintained in upb-cn-student.cls at the repository root; this copies it
# into every template folder, so each folder compiles on its own
class:
	@for dir in $(CLASS_DIRS); do cp upb-cn-student.cls $$dir/; done

clean:
	cd seminar && latexmk -C -bibtex report.tex review.tex
	cd thesis && latexmk -C -bibtex thesis.tex
	cd thesis-proposal && latexmk -C -bibtex thesis-proposal.tex
