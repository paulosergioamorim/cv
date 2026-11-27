.PHONY: all watch watch-backend watch-datascience clean

all:
	latexmk

watch:
	$(MAKE) -j2 watch-backend watch-datascience

watch-backend:
	latexmk -pvc main-backend.tex

watch-datascience:
	latexmk -pvc main-datascience.tex

clean:
	latexmk -C
	rm -rf build
