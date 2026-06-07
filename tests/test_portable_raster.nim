## Exercises the decoder-free raster surface on the portable-C path.
##
## Run with SIMD disabled to mirror the scalar code paths used on portable-C
## targets such as 32-bit ARM / ARMv6k (devkitARM, e.g. Nintendo 3DS):
##
##   nim r   -d:pixieNoSimd tests/test_portable_raster.nim
##   nim cpp -r -d:pixieNoSimd tests/test_portable_raster.nim
##
## This is a STANDALONE test on purpose: it must NOT be added to
## `tests/tests.nim`, which builds as a single program under the default
## SIMD-on configuration (a per-file `-d:pixieNoSimd` cannot be applied there).
## See `.github/workflows/build.yml` for the dedicated CI step.
##
## It depends only on the decoder-free entry point `pixie/images` (which
## re-exports chroma for `rgbx`/`ColorRGBX`). No file-format decoders are
## imported.

import pixie/images

block indexing_and_pixels:
  let img = newImage(8, 8)
  img[0, 0] = rgbx(255, 0, 0, 255)
  let c: ColorRGBX = img[0, 0]
  doAssert c.r == 255
  doAssert c.g == 0
  doAssert c.b == 0
  doAssert c.a == 255
  doAssert img.width == 8
  doAssert img.height == 8
  doAssert img.data[0] == rgbx(255, 0, 0, 255)

block smooth_sampling:
  let img = newImage(4, 4)
  img.fill(rgbx(10, 20, 30, 255))
  let s = img.getRgbaSmooth(0.5, 0.5)
  doAssert s.a == 255
  doAssert s.r == 10
  doAssert s.g == 20
  doAssert s.b == 30

block draw_blit:
  let dst = newImage(8, 8)
  let src = newImage(4, 4)
  src.fill(rgbx(0, 0, 255, 255))
  dst.draw(src)
  doAssert dst[0, 0] == rgbx(0, 0, 255, 255)

echo "portable raster path OK"
