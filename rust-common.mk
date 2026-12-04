.PHONY: check cargo-check test coverage lint docs tag upload upload-no-verify

check: cargo-check

cargo-check:
	cargo check --workspace --keep-going --all-targets

test:
	cargo nextest run --release --workspace --all-targets

coverage:
	cargo llvm-cov nextest --release --workspace --all-targets --no-report --test-threads 4
	cargo llvm-cov report --release --html --output-dir tmp/coverage
	cargo llvm-cov report --release --summary-only

lint:
	zuper-rs-lint run --manifest-path Cargo.toml

docs:
	$(MAKE) -C docs

tag:
	zuper-cargo tag --extra-tag-suffix /$(SCOPE) --allow-dirty

upload:
	zuper-cargo upload --which last-tag --allow-dirty

upload-no-verify:
	zuper-cargo upload --which last-tag --allow-dirty --no-verify

# sigil 518ce2bcde4edaacd458e36c08094c5a
# template-meta template-version=3.0
# template-meta zuper-templating-version=18.4.2612031336
