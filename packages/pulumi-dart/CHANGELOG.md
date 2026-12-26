## 3.3.1

- Include the `pulumi-stacks` agent skill and document how to install it.
- Expand the template quickstart and provider directory.

## 3.3.0

- Add `projectPath()` for resolving filesystem paths (archive outputs,
  build outputs, source dirs) against the Pulumi project root, alongside
  the existing `projectRootDirectory()`/`currentWorkingDirectory()`
  helpers. Provider plugins can run from a different working directory
  than the program, so relative paths handed to providers should go
  through `projectPath()` to land in the right place.
- Restructure the `pulumi-dart` executable on Artisanal:
  `install-language-host` flags are now parsed by the command's argument
  parser (including `--flag=value` forms), help/usage output comes from
  the runner, and previous exit codes are preserved (usage errors exit 2).
  The installer's unsupported-platform pre-check is removed; failures now
  surface from the underlying download/install steps.
- Generated programs (language host v3.4.0) now place stack code in
  `lib/stack.dart` with a `bin/main.dart` entrypoint shim, matching the
  handwritten example/template layout.

### Upgrading from 3.2.x

- Existing programs and provider SDKs can upgrade in place; dependency
  constraints of the form `pulumi: ^3.2.0` already allow 3.3.0.
- The installer now loads its script from `pulumi-v3.3.0`.

## 3.2.0

- Require Dart SDK `>=3.13.0`.
- Add strongly typed wire decode helpers (`decodeString`, `decodeInt`,
  `decodeObject`, `decodeList`, `decodeMap`, enum/input variants) used by
  regenerated provider SDKs. Generated SDKs now require `pulumi ^3.2.0`.
- Expose `StringOrInt`, `StringOrBool` and `Union<A, B>` for typed access to
  generated provider properties, including nested lists and maps.
- Preserve unknown custom resource IDs during previews and encode assets and
  archives consistently in resource properties and RPC messages.
- Keep non-UTF-8 byte strings intact through nested output envelopes. Preserve
  secrets and dependencies when a typed `Output.apply` result is unknown.
- Include source positions and parent stack traces in provider requests
  using the Pulumi 3.283.0 protocol.

### Upgrading from 3.1.x

- Upgrade Dart to 3.13 or later in the 3.x series before resolving dependencies.
  If you use the new generated SDKs, update any runtime pin below 3.2.0.
- Existing provider SDKs can pick up the runtime fixes without regeneration
  when their dependency constraints allow 3.2.0.
- The installer now loads its script from `pulumi-v3.2.0`. The language host
  has a separate release cycle. Use `pulumi-dart install-language-host --version`
  followed by a host tag to pin the binary.

## 3.1.1

- Fix `pulumi-dart install-language-host` to download its installer from the
  immutable package release tag, with flag and environment overrides for
  custom repositories and refs.

## 3.1.0

- Preserve provider properties whose names begin with `__` during serialization.
- Refresh the Pulumi RPC protocol and add `CustomTimeouts.read` support across
  resource options, transforms, provider authoring, and policy types.
- Add strongly typed `input`, `inputList`, and `inputMap` helpers for concise
  resource arguments without weakening generated SDK types.
- Add typed `Output.recover` error recovery with Pulumi metadata propagation.
- Generate positional invoke signatures for schemas using
  `multiArgumentInputs`.
- Support extension-parameterized provider packages and deduplicate package
  registration within a deployment.
- Preserve Pulumi byte-string wire values, secret metadata, unknown values, and
  typed resource references across output deserialization and reserialization.
- Add shared Pulumi language-conformance coverage and the runtime behavior
  required by the supported conformance cases.

## 3.0.0

- First stable release of the Pulumi core SDK for Dart.
- Provides the core Pulumi runtime model for Dart programs:
  - `Deployment`, `Stack`, `Config`
  - `Input`, `Output`, input collections, unions, and invoke helpers
  - `Resource`, `CustomResource`, `ComponentResource`, `ProviderResource`
  - assets, archives, stack references, aliases, and resource options
- Includes Automation API support for driving Pulumi CLI workflows from Dart.
- Includes provider authoring APIs for custom providers and component methods.
- Includes dynamic resource authoring APIs.
- Ships generated Pulumi RPC bindings required by the Dart runtime.
- Refreshes package metadata and documentation for release publication.

## 0.0.1-dev

- Initial version.
