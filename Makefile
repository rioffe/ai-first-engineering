# List of all markdown files to be converted
SOURCES := $(wildcard *.md)
# Define the target PDF filenames (e.g., file.md -> file.pdf)
TARGETS := $(patsubst %.md, %.pdf, $(SOURCES))

# Default target: convert all md files to pdf using tectonic
all: $(TARGETS)

# Rule to convert a single .md file to .pdf using tectonic
%.pdf: %.md
	@echo "Converting $< to $@ using tectonic..."
	pandoc $< --pdf-engine=tectonic -o $@

# Rule to clean up generated PDF files
clean:
	@echo "Cleaning up generated PDF files..."
	rm -f *.pdf

# Rule to clean up everything (including md files - use with caution!)
distclean: clean
	@echo "Cleaning up all files..."
	rm -f *.md

.PHONY: all clean distclean
