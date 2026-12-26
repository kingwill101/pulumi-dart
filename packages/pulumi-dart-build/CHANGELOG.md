# Changelog

## 0.1.2

- Include the `pulumi-dart-build-local-builds` agent skill and document how to install it.

## 0.1.1

- Resolve `workingDirectory` against the Pulumi project root via
  `pulumi.projectPath`, so builds and change detection land in the same
  place regardless of the working directory provider plugins run from.
  Requires `pulumi ^3.3.0`.

## 0.1.0

- Initial `DartBuild` component over `command:local:Command`, with a fluent
  `DartBuildBuilder`.
- Typed targets for every `dart compile` frontend (`exe`, `aot-snapshot`,
  `jit-snapshot`, `kernel`, `js`, `wasm`), `dart build cli`, and Flutter
  `build web` / `build bundle`.
- `pub get` and `build_runner` pre-steps with `auto|always|never` modes,
  Dart/Flutter/FVM executable resolution, and Input/Output-valued
  dart-defines.
- Automatic rebuilds via a source digest covering all build inputs
  (Dart sources, Flutter assets, `web/`, manifests, define files).
- Archive output (tarball asset) or in-place output paths.
- `DartBuildArchive` convenience component (archive forced on) over
  `DartBuild`, token `dart:build:DartBuildArchive`.
