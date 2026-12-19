# makefile for the guessing game project
# Running "make" rebuilds README.md every time, so the date and time always match the latest run.

.PHONY: all README.md clean

all: README.md

README.md:
	@printf -- '---\n---\n\n' > README.md
	@printf '# Guessing Game\n\n' >> README.md
	@printf 'A small Bash game where you try to guess how many files are in the current directory.\n\n' >> README.md
	@printf 'To play, run this command in a terminal:\n\n' >> README.md
	@printf '    bash guessinggame.sh\n\n' >> README.md
	@printf 'Date and time make was run: %s\n\n' "$$(date)" >> README.md
	@printf 'Lines of code in guessinggame.sh: %s\n' "$$(wc -l < guessinggame.sh)" >> README.md

clean:
	rm -f README.md
