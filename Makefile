# Installs every skill in ./skills by symlinking it into each agent's skills dir.
# Edits in this repo take effect immediately; no reinstall needed.

SHELL       := /bin/bash
REPO_SKILLS := $(CURDIR)/skills
TARGETS     ?= $(HOME)/.claude/skills $(HOME)/.agents/skills
SKILLS      := $(patsubst $(REPO_SKILLS)/%/SKILL.md,%,$(wildcard $(REPO_SKILLS)/*/SKILL.md))

.PHONY: help install uninstall list new

help:
	@echo "make install          symlink all skills into: $(TARGETS)"
	@echo "make uninstall        remove symlinks that point into this repo"
	@echo "make list             show skills and their install status"
	@echo "make new NAME=foo     scaffold skills/foo/SKILL.md"

install:
	@for t in $(TARGETS); do \
	  mkdir -p "$$t"; \
	  for s in $(SKILLS); do \
	    dest="$$t/$$s"; src="$(REPO_SKILLS)/$$s"; \
	    if [ -L "$$dest" ]; then \
	      [ "$$(readlink "$$dest")" = "$$src" ] && continue; \
	      echo "relink  $$dest (was -> $$(readlink "$$dest"))"; rm "$$dest"; \
	    elif [ -e "$$dest" ]; then \
	      echo "SKIP    $$dest exists and is not a symlink; move it aside first" >&2; continue; \
	    fi; \
	    ln -s "$$src" "$$dest" && echo "link    $$dest -> $$src"; \
	  done; \
	  for l in "$$t"/*; do \
	    [ -L "$$l" ] || continue; \
	    case "$$(readlink "$$l")" in "$(REPO_SKILLS)"/*) \
	      [ -e "$$l" ] || { echo "prune   $$l (removed from repo)"; rm "$$l"; };; \
	    esac; \
	  done; \
	done

uninstall:
	@for t in $(TARGETS); do \
	  for l in "$$t"/*; do \
	    [ -L "$$l" ] || continue; \
	    case "$$(readlink "$$l")" in "$(REPO_SKILLS)"/*) echo "unlink  $$l"; rm "$$l";; esac; \
	  done; \
	done

list:
	@[ -n "$(SKILLS)" ] || { echo "no skills yet (make new NAME=foo)"; exit 0; }; \
	for s in $(SKILLS); do \
	  status=""; \
	  for t in $(TARGETS); do \
	    if [ "$$(readlink "$$t/$$s" 2>/dev/null)" = "$(REPO_SKILLS)/$$s" ]; then status="$$status ✓$$t"; \
	    else status="$$status ✗$$t"; fi; \
	  done; \
	  echo "$$s:$$status"; \
	done

new:
	@[ -n "$(NAME)" ] || { echo "usage: make new NAME=my-skill" >&2; exit 1; }
	@[ ! -e "$(REPO_SKILLS)/$(NAME)" ] || { echo "skills/$(NAME) already exists" >&2; exit 1; }
	@mkdir -p "$(REPO_SKILLS)/$(NAME)"
	@printf -- '---\nname: %s\ndescription: TODO what this skill does and when to use it.\n---\n\n# %s\n\nTODO\n' "$(NAME)" "$(NAME)" > "$(REPO_SKILLS)/$(NAME)/SKILL.md"
	@echo "created skills/$(NAME)/SKILL.md; run 'make install' to link it"
