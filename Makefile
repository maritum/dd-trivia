.PHONY: serve open clean ads questions

PORT ?= 8000

serve: ## Start local server
	python3 -m http.server $(PORT)

open: ## Open in browser
	open http://localhost:$(PORT)

run: ## Start server and open browser
	open http://localhost:$(PORT) & python3 -m http.server $(PORT)

ads: ## Rebuild ads/manifest.json from image files in ads/
	@find ads -maxdepth 1 -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.gif' -o -iname '*.webp' -o -iname '*.svg' \) | sed 's|^ads/||' | sort | python3 -c "import sys,json; print(json.dumps([l.strip() for l in sys.stdin]))" > ads/manifest.json
	@echo "Updated ads/manifest.json: $$(cat ads/manifest.json)"

questions: ## Rebuild question-sets.json from YAML files
	@find . -maxdepth 1 -name '*.yaml' -type f | sed 's|^\./||' | sort | python3 -c "import sys,json; print(json.dumps([l.strip() for l in sys.stdin]))" > question-sets.json
	@echo "Updated question-sets.json: $$(cat question-sets.json)"

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-10s\033[0m %s\n", $$1, $$2}'
