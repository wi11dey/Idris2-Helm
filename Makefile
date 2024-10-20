test.tpl: build/exec/typed-helm
	$< --cg helm Test.idr -o $@

build/exec/typed-helm: typed-helm.ipkg *.idr
	idris2 --build $<
