CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6151
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6151 demo
grafico:
	./bin/ara6151 grafico assets/grafico.svg
serve:
	./bin/ara6151 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6151 demo
	./bin/ara6151 grafico /tmp/ara6151-grafico.svg
	diff assets/grafico.svg /tmp/ara6151-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6151-bin
clean:
	rm -f bin/ara6151
