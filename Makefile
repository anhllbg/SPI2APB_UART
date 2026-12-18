SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c
.DEFAULT_GOAL := help
RTL := $(sort $(wildcard src/*.v))
SEED ?= 12345
CASE ?=
ARGS ?=
PDK_ROOT ?= $(HOME)/.ciel
export PDK_ROOT
.PHONY: help rtl smoke full wrapper sta synth lec sensitivity
help:
	@echo 'make smoke | full | rtl CASE=T03 | wrapper | synth | sta | lec | sensitivity'
build/tb.vvp: $(RTL) $(wildcard tb/*.v)
	@mkdir -p build
	iverilog -g2005 -I tb -s tb_spec -o $@ $(RTL) tb/tb_spec.v
rtl: build/tb.vvp
	vvp $< +SEED=$(SEED) $(if $(CASE),+CASE=$(CASE)) $(ARGS) | tee build/rtl.log
	grep -q '^TB_SUCCESS ' build/rtl.log
smoke:
	$(MAKE) rtl CASE=T01
full:
	$(MAKE) rtl CASE= ARGS=+BONUS
wrapper:
	$(MAKE) -C test -B
	python3 -c "import xml.etree.ElementTree as ET; r=ET.parse('test/results.xml'); assert r.findall('.//testcase') and not any(r.findall('.//'+s) for s in ('failure','error','skipped'))"
synth:
	bash flow/pre_layout/synthesize.sh
sta: synth
	bash flow/pre_layout/analyze.sh
lec:
	bash formal/run.sh
sensitivity:
	bash flow/sensitivity/run.sh
