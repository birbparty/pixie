## A decoder-free subset of pixie: the core raster/Image API without the
## file-format decoders/encoders (PNG, JPEG, BMP, GIF, QOI, PPM, SVG) or zippy.
##
## Use this on size-constrained or newlib-hosted targets (e.g. Nintendo 3DS /
## ARMv6k) where you only do CPU pixel math and never call `readImage`/
## `writeFile`. For the full library including the file-format decoders,
## `import pixie` instead.
##
## What you get: `Image` and its operations (indexing, `getRgbaSmooth`, `draw`/
## blitting, fills via paints, paths), plus the color types and constructors
## (`rgbx`, `ColorRGBX`, ...) and vector/geometry helpers.
##
## Deliberately excluded: `pixie/fileformats/*`, `pixie/imagebase64` (the
## decoder/encoder surface), and `pixie/contexts`/`pixie/fonts` (decoder-free
## but they pull `fontformats` — opentype/svg font parsing — which is heavy and
## unrelated to raster pixel math). Need text? `import pixie` or
## `import pixie/fonts` explicitly.

import pixie/[common, images, paints, paths]
import bumpy, chroma, vmath

export common, images, paints, paths
export bumpy, chroma, vmath
