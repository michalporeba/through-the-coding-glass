.PHONY: preview render render-01 render-02 clean

# Root renders first (clears _site/), booklets render second (add into _site/)
render:
	quarto render
	$(MAKE) render-01
	$(MAKE) render-02

# Serve _site/ with Python — simpler than quarto preview, nothing can clear booklet dirs
preview: render
	python3 -m http.server 8080 --directory _site

render-01:
	cd booklet-01-foundations && quarto render --to html --output-dir ../_site/booklet-01

render-02:
	cd booklet-02-curiouser && quarto render --to html --output-dir ../_site/booklet-02

clean:
	rm -rf _site booklet-01-foundations/_book booklet-02-curiouser/_book
