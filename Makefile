#!make
.HELP: docs

.HELP: version ## Show the current version
version:
	@python -c "from garmin_daily.version import VERSION; print(VERSION)"

.HELP: ver-bug ## Tag the current pushed commit as the next bug version
ver-bug:
	python scripts/release.py bug

.HELP: ver-feature ## Tag the current pushed commit as the next feature version
ver-feature:
	python scripts/release.py feature

.HELP: ver-release ## Tag the current pushed commit as the next release version
ver-release:
	python scripts/release.py release

.HELP: reqs  ## Upgrade requirements including pre-commit
reqs:
	pre-commit autoupdate
	bash ./scripts/compile_requirements.sh
	uv pip install -r requirements.dev.txt
	uv pip install -e .

.PHONY: docs # mark as phony so it always runs even we have a docs folder
.HELP: docs  ## Build the documentation
docs:
	bash ./scripts/build-docs.sh
	open -a "Google Chrome" http://127.0.0.1:8000/garmin-daily/
	mkdocs serve -f docs/mkdocs-en.yml

.HELP: docs-src  ## Build the API documentation from docstrings
docs-src:
	bash ./scripts/build-docs.sh
	open -a "Google Chrome" http://127.0.0.1:8000/garmin-daily/
	mkdocs serve -f docs/mkdocs-docstrings.yml

.HELP: help  ## Display this message
help:
	@grep -E \
		'^.HELP: .*?## .*$$' $(MAKEFILE_LIST) | \
		sort | \
		awk 'BEGIN {FS = ".HELP: |## "}; {printf "\033[36m%-19s\033[0m %s\n", $$2, $$3}'
