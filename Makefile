TECHNICAL_INDEX_HOST ?= 127.0.0.1
TECHNICAL_INDEX_PORT ?= 8765
TECHNICAL_INDEX_ROOT := docs/technical
TECHNICAL_INDEX_URL := http://$(TECHNICAL_INDEX_HOST):$(TECHNICAL_INDEX_PORT)/
GODOT ?= /Applications/Godot.app/Contents/MacOS/Godot
DEMO_DIR := godot-demo
DEMO_HOME ?= /tmp/rpg_kit_demo_home
DEMO_LOG ?= /tmp/rpg_kit_demo_check.log

.PHONY: help index demo-check demo-run

help:
	@echo "Available commands:"
	@echo "  make index    Start the technical docs index at $(TECHNICAL_INDEX_URL)"
	@echo "  make demo-check  Run the Godot dry-run demo smoke check"
	@echo "  make demo-run    Open the Godot dry-run demo project"

index:
	@echo "Serving technical docs at $(TECHNICAL_INDEX_URL)"
	@echo "Press Ctrl-C to stop."
	@python3 -m http.server $(TECHNICAL_INDEX_PORT) --bind $(TECHNICAL_INDEX_HOST) --directory $(TECHNICAL_INDEX_ROOT)

demo-check:
	@mkdir -p $(DEMO_HOME)
	@HOME=$(DEMO_HOME) "$(GODOT)" --headless --path $(DEMO_DIR) --log-file $(DEMO_LOG) -- --dry-run

demo-run:
	@mkdir -p $(DEMO_HOME)
	@HOME=$(DEMO_HOME) "$(GODOT)" --path $(DEMO_DIR)
