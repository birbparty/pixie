import nimsimd/hassimd

export hassimd

const allowSimd* = not defined(pixieNoSimd) and not defined(tcc)

when allowSimd:
  when defined(amd64):
    import simd/sse2
    export sse2

    when not defined(pixieNoAvx):
      import nimsimd/runtimecheck, simd/avx, simd/avx2
      export avx, avx2

      let
        cpuHasAvx* = checkInstructionSets({AVX})
        cpuHasAvx2* = checkInstructionSets({AVX, AVX2})

    import nimsimd/sse2 as nimsimdsse2
    export nimsimdsse2

  elif defined(arm64):
    import simd/neon
    export neon

    import nimsimd/neon as nimsimdneon
    export nimsimdneon

  else:
    # Portable-C target. No SIMD backend is imported here on purpose.
    #
    # Architectures that intentionally fall through to portable C include
    # 32-bit ARM / ARMv6k (devkitARM `arm-none-eabi`, e.g. Nintendo 3DS) and
    # other newlib-hosted homebrew targets (PSP, Vita). pixie compiles and runs
    # on these via the scalar code paths.
    #
    # IMPORTANT: do NOT add a bare `elif defined(arm):` branch above. In Nim
    # `defined(arm)` is also true for 32-bit ARMv6k, which has no NEON and is a
    # supported portable-C target. Any future ARM32 SIMD backend must be gated
    # so it cannot capture ARMv6k (e.g. behind an explicit opt-in define that
    # excludes the known portable targets), and the portable-path regression
    # test (`tests/test_portable_raster.nim`, run with `-d:pixieNoSimd`) must
    # stay green.
    discard
