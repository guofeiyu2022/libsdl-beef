# libsdl-beef

Beef bindings for SDL3, SDL_ttf, SDL_mixer, and SDL_image, generated independently from the official C headers.

The generated bindings are included in `src/`, so consuming the library does not require running the generator. Native SDL binaries are not included; download the appropriate development packages and link or deploy them with your application.

## Supported versions

| Component | Version | Release tag | Upstream repository |
| --- | --- | --- | --- |
| SDL3 | 3.4.20 | `release-3.4.20` | https://github.com/libsdl-org/SDL |
| SDL_ttf | 3.2.2 | `release-3.2.2` | https://github.com/libsdl-org/SDL_ttf |
| SDL_mixer | 3.2.4 | `release-3.2.4` | https://github.com/libsdl-org/SDL_mixer |
| SDL_image | 3.4.8 | `release-3.4.8` | https://github.com/libsdl-org/SDL_image |

## Repository layout

```text
libsdl-beef/
├── BeefProj.toml             # Beef library project
├── BeefSpace.toml            # Beef workspace
├── src/
│   ├── SDL3.bf               # Generated SDL3 bindings
│   ├── SDL_ttf.bf            # Generated SDL_ttf bindings
│   ├── SDL_mixer.bf          # Generated SDL_mixer bindings
│   └── SDL_image.bf          # Generated SDL_image bindings
└── tools/
    ├── GenerateBindings.cpp  # C++ binding generator
    └── build-bindings.ps1    # Generator build and invocation script
```

`build/` and `third_party/` are local working directories and should not be committed. Native binaries placed in `dist/` are included in the repository.

## Prepare the SDL sources

Binding regeneration requires the source headers for all four components. Download the source archives or clone the repositories at the exact release tags shown above, then place them under `third_party/`:

```text
third_party/
├── SDL3/
│   └── include/SDL3/
├── SDL_ttf/
│   └── include/SDL3_ttf/
├── SDL_mixer/
│   └── include/SDL3_mixer/
└── SDL_image/
    └── include/SDL3_image/
```

The script verifies the version macros in each component before generating anything. SDL_ttf, SDL_mixer, and SDL_image headers may include SDL3 headers, so all four include directories must be available together.

## Generate the bindings

### Requirements

The current generation script targets a Windows host and requires:

- Windows PowerShell.
- An Android NDK installation containing `clang.exe` and `clang++.exe`.
- Visual Studio C++ build tools with `link.exe`.
- A Windows SDK.

The generator is written in C++ without the C++ standard library. NDK `clang++` compiles it for the Windows host, and NDK Clang prints normalized C ASTs using the Android target. No C#, Python, or additional generator runtime is required.

### Run

From the repository root:

```powershell
.\tools\build-bindings.ps1
```

The script automatically selects the newest installed NDK under the Android SDK `ndk` directory. To select one explicitly:

```powershell
.\tools\build-bindings.ps1 -AndroidNdk "C:\path\to\android-ndk"
```

The script regenerates all four files in `src/`. Generated files are marked as automatic output and should not be edited by hand. When only the generator changes, `-ReuseAst` can reuse the existing AST text in `build/ast/`.

## Prepare native binaries

Download the Windows VC development packages and Android development packages from the official GitHub Releases pages. The binary versions must match the binding versions in the table above.

A typical local layout is:

```text
dist/
├── windows/x64/
│   ├── lib/
│   └── bin/
└── android/
    ├── arm64-v8a/
    ├── armeabi-v7a/
    ├── x86/
    └── x86_64/
```

Keep the complete dependency set from each development package rather than copying only the four main SDL libraries.

- On Windows x64, link against the matching `.lib` import libraries and make the corresponding DLLs available at runtime.
- On Android, package the `.so` files for each required ABI, including transitive dependencies supplied by the development package.

## Use in a Beef project

Add this repository as a Beef project dependency and use the `SDL3` namespace. The project produces a `BeefLib`; the `.bf` files contain C declarations and type layouts, not the native SDL implementation.

Your application must still provide the matching native libraries during linking and at runtime. Configure library search paths, DLL deployment, or Android JNI library packaging according to your target platform.

## Upstream licenses

The SDL components use the zlib license. Preserve the upstream license notices when redistributing their headers, source code, or native binaries.
