CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3508-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3508 demo
grafico:
	./bin/ara3508 grafico assets/grafico.svg
serve:
	./bin/ara3508 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3508 demo
	./bin/ara3508 grafico /tmp/ara3508-grafico.svg
	diff assets/grafico.svg /tmp/ara3508-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3508-bin
clean:
	rm -f bin/ara3508-bin
