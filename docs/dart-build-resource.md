# DartBuild component — plan

Status: **implemented** in `packages/pulumi-dart-build/` (v0.1.0),
including a modern `DartBuildArchive` component (token
`dart:build:DartBuildArchive`, `DartBuildArgs`-based) in the same barrel.
No compatibility shims are kept: the old faas `DartBuildArchive` API was
removed outright (see the faas changelog migration note). This document
records the scope, the decisions taken, and the API as built; the
Migration/Phased sections below describe the original plan, superseded
where they mention compatibility wrappers.

Implementation notes (deviations from the sketch below, all deliberate):

- A fluent `DartBuildBuilder` sits on top of `DartBuild`/`DartBuildArgs`
  (chainable setters + target shortcuts); the args constructor is unchanged.
- The shell `tar` step is retained instead of native `archivePaths` globs:
  tar preserves the intended layout (output tree rooted at its top level —
  `bin/server`, `index.html`) and executable bits, which globs (relative to
  the working directory) would nest under the output path.
- `build_runner` auto-detection checks the package's own `pubspec.yaml` /
  own `.dart_tool/package_config.json` only; walking up to a merged pub
  workspace config false-triggers for every workspace member.

## Summary

Add a reusable, typed `DartBuild` resource for running the standard local
Dart/Flutter builds as part of a Pulumi deployment:

- `dart compile exe|aot-snapshot|jit-snapshot|kernel|js|wasm`
- `dart build cli`
- `build_runner` and `pub get` pre-steps
- `flutter build web`
- `flutter build bundle`

…producing a Pulumi archive (and/or plain output paths) that downstream
resources can consume, with automatic rebuilds when inputs change.

## Decisions taken

| Decision | Choice |
| --- | --- |
| Package home | **New package `pulumi_dart_build`** (`packages/pulumi-dart-build/`), provider-neutral, including `DartBuildArchive`. `pulumi_dart_faas` no longer contains build code. |
| Resource model | **Component resource wrapping `command:local:Command`** — same mechanism `DartBuildArchive` uses today. No new provider binary to ship, install, or version. |
| v1 scope | **Dart targets + Flutter `web` and `bundle`**. Mobile/desktop Flutter targets are a later phase (see Non-goals). |

### Alternatives considered

- **True `CustomResource` backed by a provider plugin**
  (`pulumi-resource-dart-build*`). Proper `check`/`diff`/`read` and structured
  outputs, but it means a published binary per OS/arch, an install/update
  story, and a release matrix — heavy for what is fundamentally "run a local
  command with good triggers". Revisit only if the component model hits a
  hard limit. Note the provider-authoring APIs in
  `packages/pulumi-dart/lib/src/provider/` exist if this is ever needed.
- **Dynamic resource** (`package:pulumi/dynamic.dart`). The core SDK itself
  notes that "runtime execution of serialized provider payloads is evolving"
  (`lib/src/dynamic/dynamic.dart`), so it is not a stable foundation for a
  build resource today.
- **Extend `DartBuildArchive` in `pulumi_dart_faas` in place.** Fastest, but
  that package drags in the AWS/GCP/Docker dependencies; a Flutter-web user
  deploying to, say, object storage + CDN should not need any of them.
  A standalone package depends only on `pulumi` + `pulumi_command`.
- **Putting it in the core `pulumi` package.** Core should stay minimal;
  every stack would gain a `pulumi_command` dependency for a build helper
  most stacks never use.

## Current state (what exists today)

`packages/pulumi-dart-faas/lib/src/build/` already implements a local build
as a `ComponentResource` (`DartBuildArchive`, token
`dart:faas:build:DartBuildArchive`) over `command:local:Command`:

- Targets: `dart compile exe`, `aot-snapshot`, `jit-snapshot`, `kernel`,
  `js`, `wasm`, and `dart build cli` (sealed `DartBuildTarget`).
- `build_runner build --delete-conflicting-outputs` pre-step, auto-detected
  from `.dart_tool/package_config.json` (`auto|always|never`).
- Rebuild detection: SHA-256 digest of `.dart` files plus
  `pubspec.yaml`/`pubspec.lock`/`build.yaml`, ignoring `.dart_tool`, `.git`,
  `build`, `build_deploy`; passed as `triggers`, overridable via `triggers`.
- Dart executable resolution: explicit argument, else the running
  executable, else `PATH`.
- Output: the script `tar -czf`s a staging directory and the command's
  `archivePaths` picks the tarball up as an archive asset.

Limitations that motivate the new package:

1. **Server-shaped only.** It always archives a single-file build into a
   staging tree. Flutter web/bundle produce output *directories*
   (`build/web`, `build/flutter_assets`, …) with different shapes.
2. **Dart-only.** No Flutter targets, `flutterExecutable` resolution, or
   Flutter-specific flags (`--base-href`, dart-defines from file, wasm mode…).
3. **Plain-string arguments.** `entryPoint`, target OS/arch, and extra
   arguments are static strings rendered synchronously in the constructor.
   Values that come from other resources (e.g. an `APPWRITE_PROJECT_ID`
   output used as `--dart-define`, as in
   `cookbook/appwrite-taskboard/infra/lib/stack.dart`) cannot be expressed
   cleanly; today's workaround is string interpolation, which is wrong for
   `Output`s.
4. **Digest misses non-Dart inputs.** Flutter assets, `web/index.html`,
   fonts/images, and `--dart-define-from-file` inputs changing would not
   trigger a rebuild.
5. **Manual `tar` in the shell script.** POSIX-only (`set -eu`, `rm`, `tar`),
   duplicates what the command provider's `archivePaths` globs already do,
   and forces a staging-directory dance per target.
6. **Wrong dependency weight.** Living in `pulumi_dart_faas` couples a
   generic build helper to AWS/GCP adapters.

Also note what is **not** a `DartBuild` use case: the cookbook's Appwrite
Sites stack passes `flutter build web …` / `dart build cli …` as
*remote* `buildCommand` strings executed by Appwrite's builder. `DartBuild`
is local-only; remote-build strings stay as they are.

## Target inventory (standard Dart/Flutter build surface)

Flags verified against `dart --help` / `flutter build --help` on
Dart 3.14-dev / Flutter 3.52-dev. The sealed-target API should cover the
common, stable flags typed; everything else goes through an
`additionalArguments` escape hatch so new CLI flags never need a breaking
API change.

### Cross-cutting (all targets)

- Working directory the build runs in (package dir; may be a workspace member).
- Entry point / target file (`-t` where supported, positional for `compile`).
- Executable resolution: explicit `dartExecutable`/`flutterExecutable`, else
  active SDK (FVM), else `PATH`. Flutter's SDK bundles Dart, so resolution
  should prefer the sibling of a configured `flutter` when only `dart` is set.
- `pub get` pre-step (`dart pub get` / Flutter's implicit `--pub`) with
  `auto|always|never`; `auto` = only when `.dart_tool/package_config.json`
  is missing/stale. (Flutter build already runs it; Dart compile does not.)
- `build_runner build` pre-step with `auto|always|never` (existing
  detection), plus typed pass-throughs for `--release`, `--config`,
  `--build-filter`, `--define`, `--verbose`, `--workspace` as needed.
- Environment variables for the build process (`Input<Map<String, String>>`).
- Arbitrary `preCommands`/`postCommands` shell snippets (custom codegen,
  `flutter precache`, signing prep, …) — the escape hatch for anything not
  modelled.
- Rebuild triggers: automatic source digest (below) merged with any
  user-supplied `triggers`.
- Timeouts via the child's `CustomResourceOptions.customTimeouts`
  (Flutter web builds are slow; 30m is a sane example, not a default).

### Dart — `dart compile`

Shared: `-o/--output`, `-D/--define` (repeatable/comma-separated),
`--enable-asserts`, `-p/--packages`, `-S/--save-debugging-info`,
`--depfile`, `--verbosity`, extra arguments.

| Target | Command | Typed extras |
| --- | --- | --- |
| executable | `compile exe` | `--target-os` (`android,fuchsia,ios,linux,macos,windows`), `--target-arch` (`arm,arm64,ia32,riscv32,riscv64,x64`), `--target-sanitizer` (`none`), `-S` |
| aot-snapshot | `compile aot-snapshot` | as exe (run via `dartaotruntime`) |
| jit-snapshot | `compile jit-snapshot` | training arguments (positional, after the entry point) |
| kernel | `compile kernel` | `--[no-]link-platform`, `--[no-]embed-sources` |
| javascript | `compile js` | `-O0..4` (validate range, as today), `-m/--minify`, `--csp`, `--no-source-maps`, `--enable-asserts`; detailed diagnostic flags via escape hatch. Produces `.js` + optional `.js.map` |
| webAssembly | `compile wasm` | `--[no-]source-maps`, `--enable-asserts`, `--depfile`. Produces `.wasm` + `.mjs` (+ map) |

### Dart — `dart build cli`

`dart build cli -t <target> -o <output> [--packages] [--enable-asserts]
[--verbosity] [--depfile] [--target-sanitizer] [--target-os] [--target-arch]
[--root-package]`. Output lands in `<output>/bundle/` (`bin/`, `lib/` with
native assets/hooks). This is the hook-friendly server bundle; native-asset
code hooks run automatically as part of the build, so the digest must
include `hook/` sources (it will, being all-files — see below).

### Flutter — `flutter build web` (v1)

`-t/--target` (default `lib/main.dart`), `-o/--output` (default `build/web`),
mode (`--debug|--profile|--release`), `--[no-]pub`, `--build-name`,
`--build-number`, `-D/--dart-define` (repeatable),
`--dart-define-from-file` (repeatable), `--web-define`,
`--web-define-from-file`, `--base-href` (validate leading/trailing `/`),
`--static-assets-url`, `--[no-]web-resources-cdn`, `-O/--optimization-level`
(0–4), `--[no-]source-maps`, `--csp`, `--[no-]native-null-assertions`,
`--[no-]tree-shake-icons`, `--wasm` with `--[no-]strip-wasm` /
`--[no-]wasm-dry-run`.

### Flutter — `flutter build bundle` (v1)

`--debug` (default) / `--profile` / `--release`, `-t/--target`,
`--build-name`/`--build-number`, `-D/--dart-define`,
`--dart-define-from-file`, `--depfile`, `--target-platform`
(`android-arm`, `android-arm64`, `android-x64`, `ios`, `darwin`, `linux-x64`,
`linux-arm64`, `linux-riscv64`, `windows-x64`, `windows-arm64`),
`--asset-dir` (default `build/flutter_assets`), `--[no-]pub`,
`--[no-]track-widget-creation`.

### Deferred (post-v1, same API shape)

Flutter mobile/desktop: `apk`, `appbundle`, `aar`, `ios`, `ipa`,
`ios-framework`, `macos`, `macos-framework`, `swift-package`, `windows`,
`linux` — these add flavors, obfuscation/`--split-debug-info`,
`--analyze-size`/`--code-size-directory`, codesigning, simulators, Gradle/
Xcode arguments, and hard host-OS requirements (Xcode builds only on macOS).
They fit the same sealed-target model later; they are not needed to serve
web/server deployments and would bloat v1 testing.

## Proposed API

Package `pulumi_dart_build`, mirroring the conventions of
`pulumi_dart_faas` (plain arg classes constructed with `.new(...)`-friendly
named parameters, `Input<T>` where a value may come from another resource).

```dart
import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_dart_build/pulumi_dart_build.dart' as dart_build;

// 1. Dart server executable -> archive (the DartBuildArchive case today)
final server = dart_build.DartBuild(
  'server',
  args: dart_build.DartBuildArgs(
    workingDirectory: './backend',
    target: dart_build.DartBuildTarget.executable(
      entryPoint: 'bin/server.dart',
      targetOs: dart_build.DartBuildOs.linux,
      targetArch: dart_build.DartBuildArch.x64,
    ),
  ),
);
server.archive; // pulumi.Output<dynamic> archive asset

// 2. Flutter web -> archive for upload to object storage / a static host
final web = dart_build.DartBuild(
  'web',
  args: dart_build.DartBuildArgs(
    workingDirectory: './mobile',
    target: dart_build.DartBuildTarget.flutterWeb(
      mode: dart_build.FlutterBuildMode.release,
      baseHref: '/app/',
      dartDefines: {'APP_ID': appIdOutput},   // Input values allowed
      wasm: true,
    ),
  ),
);

// 3. Plain Dart web (js / wasm)
final js = dart_build.DartBuild(
  'site',
  args: dart_build.DartBuildArgs(
    target: dart_build.DartBuildTarget.javascript(
      entryPoint: 'web/main.dart',
      optimizationLevel: 2,
    ),
  ),
);
```

### Shape

- `DartBuild extends ComponentResource`, token
  `dart:build:DartBuild` (finalise in Phase 1). Child:
  `command:local:Command` with `parent: this`.
- `DartBuildArgs`:
  - `target` (required): sealed `DartBuildTarget` —
    `executable`, `aotSnapshot`, `jitSnapshot`, `kernel`, `javascript`,
    `webAssembly`, `cli`, `flutterWeb`, `flutterBundle`. Entry point lives
    **on the target** (not the args): `build cli` and Flutter want named
    `-t`, `dart compile` wants a positional, and only `cli` may omit it
    (single file in `bin/`). This also fixes the faas API, where
    `entryPoint` sits on the args while the CLI-shaped targets repeat it.
  - `workingDirectory` (default `.`), `dartExecutable`,
    `flutterExecutable` (resolution as described above).
  - `pubGet`: `auto|always|never` (default `auto`).
  - `buildRunner`: `auto|always|never` (default `auto`, detection reused
    from faas) + optional `buildRunnerArguments`.
  - `environment`: `Input<Map<String, String>>?`.
  - `additionalArguments`: escape-hatch `List<String>` appended to the
    build command (plain strings; quote-sensitive callers beware).
  - `preCommands` / `postCommands`: `List<String>` shell snippets.
  - `triggers`: extra `Input<List<dynamic>>` merged with the digest.
  - `digest`: `auto|off` (default `auto`) — see Change detection.
  - `archive`: `bool` (default `true`) — whether to surface an archive
    asset via the command's `archivePaths`, or only build in place and
    expose `outputPath` for downstream local consumers.
- Outputs: `archive` (`Output<dynamic>`), `assets`
  (`Output<Map<String, dynamic>?>`, from `assetPaths` when requested),
  `stdout`, `stderr` (`Output<String>`), and `outputPath`
  (`Output<String>` — statically known, returned for convenience).
- Enums: `DartBuildOs`, `DartBuildArch`, `FlutterBuildMode`
  (`debug|profile|release`), `DartVerbosity` where the CLI takes one.
  Validation in factories (e.g. JS `-O` range, `--base-href` slashes),
  following the existing `RangeError` precedent in faas.

### Script rendering & execution

- One pure render function per target family (`renderExecutableScript`,
  `renderFlutterWebScript`, …), unit-tested like today's
  `build_script_test.dart`. Scripts stay POSIX `sh` (`set -eu`, single-quote
  escaping as today); `interpreter` is pass-through so Windows users can
  point at Git Bash if they must. v1 documents POSIX as the supported path,
  and the constructor throws a clear error on Windows instead of emitting a
  script that silently fails under `cmd`.
- Prefer the command provider's native `archivePaths` globs
  (`<outputPath>/**` for directories; file + sidecars for `js`/`wasm`) over
  shelling out to `tar`. **Phase-0 spike must verify** executable-bit
  preservation in the produced archive (Lambda `bootstrap` and CLI bundles
  need `+x`); if bits are lost, keep the tar step for file targets only.
- `create` and `update` get the same script (rebuild semantics); `delete`
  is unset by default, optionally `rm -rf` the output when
  `cleanOnDelete: true`.
- **Input-valued arguments** (defines, environment): render the script
  through `Output.apply` when any rendered value is an `Input`, instead of
  interpolating `Output`s into strings. Plain values keep today's
  synchronous rendering. Either way the rendered script contains the define
  *values*, which land in Pulumi state — document that secrets do not belong
  in defines; secret values should flow through `environment` + `$VAR`
  references in `additionalArguments` instead (open question below).

### Change detection

- Default trigger: SHA-256 digest over **all files** under
  `workingDirectory` except ignored directories (`.dart_tool`, `.git`,
  `build`, the target's output directory, archive outputs) — not just
  `.dart`. This covers Flutter `assets/`, `web/`, fonts, `hook/` sources,
  `.env`/define-files, and manifests (`pubspec.yaml`, lockfile, `build.yaml`
  are naturally included). Symlinks not followed (as today).
- Trade-off: digesting everything is slower on huge trees than the current
  `.dart`-only filter. Mitigations: `digest: .off` + explicit `triggers`,
  and ignoring well-known heavy dirs. Keep the digest synchronous and
  constructor-time, like today (it runs during program execution, before
  preview completes — same behaviour as `DartBuildArchive`).
- Monorepo note: if `workingDirectory` is a workspace member, the root
  `pubspec.lock` is outside it. `triggers` is the documented workaround;
  hashing above the working directory is out of scope.

## Migration from `pulumi_dart_faas`

1. Move `lib/src/build/*` (args/target/script/build_runner/source_digest/
   dart_executable) into `pulumi_dart_build`, generalising as above.
2. Reimplement `DartBuildArchive` in faas as a delegating wrapper
   (`DartBuild` + re-exported target/args types), keeping
   `DartBuildArchiveArgs` source-compatible where practical and marking the
   old types deprecated. Existing stacks must not churn: the child command
   name/inputs should reproduce the old script for the `exe` default so
   existing state updates in place (verify in Phase 1; if the script text
   changes, users get one rebuild — acceptable, but call it out).
3. Update faas examples (`binary-upload`) and README to point at the new
   package for non-FaaS use.

## Phased plan

- **Phase 0 — spikes (timeboxed):**
  1. `archivePaths` executable-bit and empty-directory behaviour.
  2. Script-from-`Output` rendering (defines from another resource)
     end-to-end in a scratch stack.
  3. Flutter executable resolution under FVM (`.fvm/flutter_sdk`, `fvm`
     shims) and sibling-of-dart discovery.
  4. Confirm Flutter web/bundle default modes and output dirs on the
     pinned SDK.
- **Phase 1 — package + Dart targets:** skeleton package (workspace member
  via the root `packages/**` glob; deps `pulumi`, `pulumi_command` only),
  moved/generalised helpers, `DartBuild` with all `dart compile` targets +
  `dart build cli` + `pub get`/`build_runner` pre-steps, generalised
  digest, unit tests (render/quoting/digest/resolution) at parity with or
  beyond faas's current suites.
- **Phase 2 — Flutter targets:** `flutterWeb`, `flutterBundle`, define-file
  support, executable resolution, render tests, one smoke integration
  (build the minimal fixture app's web output in a temp dir).
- **Phase 3 — faas migration:** wrapper + deprecations, example/README
  updates, CHANGELOG entries in both packages.
- **Phase 4 — docs & publish prep:** package README + example stack
  (local-backend runnable), pub.dev publishing checklist following the
  other hand-written packages. No template yet; a `dart-web`/static-site
  template is a follow-up decision.

## Testing strategy

- **Unit (existing pattern):** script rendering per target/flag incl.
  quoting of spaces/single-quotes; `build_runner` detection; executable
  resolution; digest sensitivity (`.dart`, asset, `web/index.html`,
  define-file changes trigger; `build/` output does not).
- **Script smoke:** render a script, execute it under `/bin/sh` in a temp
  fixture package for `js`, `cli`, and `exe` targets; assert outputs exist.
  Flutter web smoke gated on a Flutter SDK being present.
- **Stack-level:** a minimal example with a local backend
  (`pulumi preview` shows the command; `up` twice → second is a no-op;
  touch a source file → rebuild). Add to `integration_tests` only if it
  fits the harness cheaply; otherwise keep as a documented manual check.

## Open questions

1. **Secrets in defines:** rendered script is stored in state (secret inputs
   are encrypted by Pulumi, but preview/logs may still show them).
   Recommendation: document env-var indirection (above); optionally add a
   typed `secretDefines` that renders `$ENV_VAR` references. Decide in
   Phase 0 spike 2.
2. **Token/URN naming:** `dart:build:DartBuild` vs aligning with faas's
   `dart:faas:build:DartBuildArchive`. Component tokens are cheap to choose
   now and expensive to change after publish.
3. **Multiple builds, one working directory:** two `DartBuild`s in the same
   package with different outputs must not `rm -rf` each other's trees —
   scripts only clean their own output path (verify per target; Flutter's
   `build/` is shared and Flutter itself owns it).
4. **Windows:** v1 POSIX-only with a clear error, or invest in `cmd`/
   PowerShell rendering? Recommendation: POSIX-only for v1, revisit on
   demand.
5. **`assets` output:** expose `assetPaths` (per-file assets) by default or
   only `archive`? Default to archive-only; assets are opt-in.

## Non-goals (v1)

- Remote/containerised builds (Docker, remote builders, Appwrite-style
  `buildCommand` strings) — `DartBuild` is local by construction.
- Flutter mobile/desktop targets, code signing, store publishing.
- A provider plugin / true custom resource (see Alternatives).
- `dart analyze`/`test` steps — available today via `preCommands` if wanted;
  not modelled in v1.
- Watching/rebuilding outside the Pulumi lifecycle (`runOutput`-style
  always-run semantics belong to `command`'s invoke APIs, not this
  component).
