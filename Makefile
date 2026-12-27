CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4846-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4846 demo
grafico:
	./bin/ara4846 grafico assets/grafico.svg
serve:
	./bin/ara4846 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4846 demo
	./bin/ara4846 grafico /tmp/ara4846-grafico.svg
	diff assets/grafico.svg /tmp/ara4846-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4846-bin
clean:
	rm -f bin/ara4846-bin
