# targets that aren't filenames
.PHONY: all clean build serve
.DELETE_ON_ERROR:

all: build

BIBBLE ?= bibble
JEKYLL ?= bundle exec jekyll

_includes/pubs.html: bib/pubs.bib bib/publications.tmpl
	mkdir -p _includes
	$(BIBBLE) $+ > $@.tmp
	mv $@.tmp $@

build: _includes/pubs.html
	$(JEKYLL) build

# you can configure these at the shell, e.g.:
# SERVE_PORT=5001 make serve
SERVE_HOST ?= 127.0.0.1
SERVE_PORT ?= 5000

serve: _includes/pubs.html
	$(JEKYLL) serve --port $(SERVE_PORT) --host $(SERVE_HOST)

clean:
	$(RM) -r _site _includes/pubs.html.tmp
