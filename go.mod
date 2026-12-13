module gitlab.com/kilianpaquier/website

go 1.24.0

toolchain go1.27.5

// replace github.com/kilianpaquier/hugo-primer => ../hugo-primer

// Hugo 0.156+ compatibility (https://github.com/joshed-io/reveal-hugo/pull/176)
replace github.com/joshed-io/reveal-hugo => github.com/cengique/reveal-hugo v0.0.0-20260808212124-dfdacfe4cd9e

require (
	github.com/g21589/PPTX2HTML v0.0.0-20261024131050-c8a96ebef451 // indirect
	github.com/joshed-io/reveal-hugo v0.0.0-20260519124615-94e8660849de // indirect
	github.com/kilianpaquier/hugo-primer v1.5.1 // indirect
)
