# Mini-project Makefile for nvim-stone Diamond Belt exercises
# Used as context for lesson 11.13 (Debugging Workflow)

.PHONY: test lint clean

test:
	nvim --headless -u tests/minimal_init.lua -c "PlenaryBustedDirectory tests/ {minimal_init = 'tests/minimal_init.lua'}" -c "qa"

lint:
	luacheck src/ tests/

clean:
	rm -f *.log
