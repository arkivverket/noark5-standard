#!/usr/bin/make -f

SPHINX-BUILD = sphinx-build

VERSION = 6.0
.PHONY: build/5/v$(VERSION)
build/5/v$(VERSION): kapitler/conf.py kapitler/*.rst avledet/krav.rst
	mkdir -p $@
	[ -h kapitler/avledet ] || ln -s ../avledet kapitler
	$(SPHINX-BUILD) kapitler $@

.PHONY: sphinx-clean
sphinx-clean:
	$(RM) -r build/5/v$(VERSION)/{_images,_sources,_static,avledet}
	$(RM) build/5/v$(VERSION)/*
	unlink kapitler/avledet

# Rule useful for comparing official XSD with content of spesification
avledet/krav.tsv: kapitler/1*.rst scripts/krav-rst2csv
	./scripts/krav-rst2csv tsv
avledet/krav.rst: kapitler/1*.rst scripts/krav-rst2csv avledet/krav.tsv
	./scripts/krav-rst2csv rst

# Last ned filer til arkiv-mappen
.PHONY: arkiv
arkiv:
	cd $@ \
		&& wget "https://www.arkivverket.no/forvaltning-og-utvikling/noark-standarden/noark5-standarden/_/attachment/download/e9640b03-11e4-4173-af3c-d95e1d9f49ee:73a4ba19e939b17d59516f3160e1350b65052b6e/Noark%205%20versjon%206.docx" \
		&& wget "https://www.arkivverket.no/forvaltning-og-utvikling/noark-standarden/noark5-standarden/_/attachment/download/0ce425bd-9399-4624-9fd2-51c850b631da:2b49af53dfabd815d14cd900d270c5e84092461c/Noark%205%20versjon%206.pdf" \
		&& wget "https://www.arkivverket.no/forvaltning-og-utvikling/noark-standarden/noark5-standarden/_/attachment/download/319b9be8-264e-4732-b4f6-18dd4cbd2bab:712d480702f356d3299974b4c6476331d868abb1/Noark%205%20versjon%206%20vedlegg%201%20Metadatakatalog.docx" \
		&& wget "https://www.arkivverket.no/forvaltning-og-utvikling/noark-standarden/noark5-standarden/_/attachment/download/21f0d25c-382a-4a77-b656-66219e5c7497:ed2ac92b62b142ddc43cfac9e9b342dec0593c60/Noark%205%20versjon%206%20vedlegg%201%20Metadatakatalog.pdf" \
	&& wget "https://www.arkivverket.no/forvaltning-og-utvikling/noark-standarden/noark5-standarden/_/attachment/download/9220973e-2527-4c6d-9912-c667da414f59:bbfbaf5ba6ae8654968c82958483d73a756582b7/Noark%205%20versjon%206%20vedlegg%202%20Metadata%20gruppert%20p%C3%A5%20objekter.docx" \
	&& wget "https://www.arkivverket.no/forvaltning-og-utvikling/noark-standarden/noark5-standarden/_/attachment/download/a5ff57f6-2ff5-4570-8176-959fb381ccc7:5ff2bed06444122482a8a219cb2cf209958f0a6e/Noark%205%20versjon%206%20vedlegg%202%20Metadata%20gruppert%20p%C3%A5%20objekter.pdf"

## Kommandor brukt for å konvertere docx-fil til rst med Pandoc
#_noark5-versjon6.md: noark5-versjon6.docx
#	mkdir --parents $(dir $@)
#	pandoc $^ \
#		--extract-media="" \
#		--reference-location=block \
#		--to=markdown-simple_tables-multiline_tables-grid_tables \
#		-o $(notdir $@)
#	rm -r $(dir $@)/media
#	mv --target-directory=$(dir $@) $(notdir $@) media
#	# Fjern nummerering fra overskrifter
#	sed -i 's/\(^#\+ \)[0-9]\(\|\.[0-9]\) /\1/' $@
#
#.PHONY: kapitler
#kapitler: _noark5-versjon6.md
#	[ -d media ] || mv --target-directory=$(dir $@) media
#	cd $@ && \
#		cat $(notdir $<) | sed 's/\(^#\+ \)[0-9]\(\|\.[0-9]\) /\1/' \
#		| csplit --prefix="" --suffix="%02d.md" - "/^# /" "{*}" \
#		&& csplit --prefix="00_" --suffix="%02d.md" 00.md "/^\*\*/" "{*}"
#	@#
#	# kapitler/index.md er blitt redigert manuelt.
#	@#mv kapitler/{00_00,index}.md
#	@#sed -i '1!b;s/^/# /' kapitler/index.md
#	@#
#	mv kapitler/{00_01,010-forord}.md
#	sed -i 's/\*\*\([^*]*\)\*\*/# \1 {-}/' kapitler/010-forord.md
#	rm kapitler/00*.md
#	@#
#	rm kapitler/01.md  # innholdsfortegnelse
#	@#
#	#mv kapitler/{02,110-innledning}.md
#	rm kapitler/02.md
#	mv kapitler/{03,120-noark-5-datamodell}.md
#	mv kapitler/{04,130-dokumentfangst}.md
#	mv kapitler/{05,140-sikkerhet-og-tilgang}.md
#	mv kapitler/{06,150-integrasjonsloesninger}.md
#	mv kapitler/{07,160-soek-gjennfinnig-og-bruk}.md
#	mv kapitler/{08,170-dokumentasjon-av-oppgavestoette}.md
#	mv kapitler/{09,180-bevaring-kassasjon-og-uttrekk}.md
#	mv kapitler/{10,210-tillegg-1-ordforklaringer}.md
#	mv kapitler/{11,220-tillegg-1-detaljert-beskrivelse-av-objektene-i-modellen}.md
#	mv kapitler/{12,310-litteraturliste}.md
#
#KAPITLER_MD := $(wildcard kapitler/*.md)
#KAPITLER_RST := $(patsubst %.md,%.rst,$(KAPITLER_MD))
#kapitler/%.rst: kapitler/%.md
#	pandoc \
#		--list-tables \
#		-o $@ \
#		$<
