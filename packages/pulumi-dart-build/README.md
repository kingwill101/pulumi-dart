# pulumi_dart_build

[![pub.dev](https://img.shields.io/pub/v/pulumi_dart_build.svg)](https://pub.dev/packages/pulumi_dart_build)
[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](https://github.com/kingwill101/pulumi-dart/tree/master/packages/pulumi-dart-build)

[Pulumi Dart quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)

Run the standard local Dart/Flutter builds as part of a Pulumi deployment,
and consume the result as a Pulumi archive (or in place on disk).

```sh
dart pub add pulumi pulumi_dart_build
```

## Agent skill

With `pulumi_dart_build` as a direct dependency, install the
[pulumi-dart-build-local-builds skill](skills/pulumi-dart-build-local-builds/SKILL.md) from your project directory.

```bash
dart run skills@ get -p pulumi_dart_build
```

## Targets

- `dart compile exe`, `aot-snapshot`, `jit-snapshot`, `kernel`, `js`, `wasm`
- `dart build cli` bundles
- `flutter build web` and `flutter build bundle`

Each target is a typed factory on `DartBuildTarget`; common CLI flags are
typed fields, everything else goes through `additionalArguments`. Builds
run locally via `command:local:Command` and re-run automatically when the
source digest (all build inputs: Dart sources, Flutter assets, `web/`,
manifests, define files) or an explicit trigger changes. `pub get` and
`build_runner build` run as pre-steps (`auto|always|never`).

## Examples

Builder style:

```dart
final server = dart_build.DartBuildBuilder('server')
    .executable(entryPoint: 'bin/server.dart')
    .workingDirectory('./backend')
    .define('GREETING', 'hello')
    .pubGet(dart_build.DartPubGetMode.always)
    .build();
registerOutputs({'archive': server.archive});
```

Args style (equivalent):

```dart
final web = dart_build.DartBuild(
  'web',
  args: dart_build.DartBuildArgs(
    workingDirectory: './mobile',
    target: dart_build.DartBuildTarget.flutterWeb(
      baseHref: '/app/',
      dartDefines: {'APP_ID': appIdOutput}, // plain, Input, or Output values
      wasm: true,
    ),
  ),
);
```

Outputs: `archive` (Pulumi archive asset), `stdout`, `stderr`,
`assets` (when `assetPaths` is set), and `outputPath` (known statically).

See [`example/server-exe`](example/server-exe) for a runnable stack.

## Notes

- Builds are **local** and the generated script is POSIX shell. On Windows,
  pass `interpreter` (for example Git Bash) or the component throws a clear
  error instead of emitting an unrunnable `cmd` script.
- Dart/Flutter executables resolve from configuration, the running program,
  FVM (`.fvm/flutter_sdk`, `.fvmrc`), then `PATH`.
- Defines are rendered into the build script, which is stored in Pulumi
  state. Do not put secrets in defines; pass them via `environment` and
  reference them from `additionalArguments` instead.
- Remote/containerised builds are out of scope: run the same commands in
  your builder (for example a `buildCommand` string) instead.
- `DartBuildArchive` is the archive-forcing convenience component over
  `DartBuild` (same args; `archive` is forced on).

Design background: [`docs/dart-build-resource.md`](https://github.com/kingwill101/pulumi-dart/blob/master/docs/dart-build-resource.md).
