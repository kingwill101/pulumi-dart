# Pulumi Dart Readiness Tracker

Last updated: 2026-02-28

## Executive Status

- Can we deploy infrastructure with Pulumi Dart today? **Yes, for core flows.**
- Is Pulumi Dart at parity with Pulumi Node/Python/Go? **No.**
- Primary blocker: **long-tail generator/schema parity edge cases** (core generation flow is now operational).

## What Works Today

Validated on this checkout with:

```bash
go test -count=1 -run 'Test(StackOutputsDart|ConfigSecretsWarnDart|StackOutputsProgramErrorDart|StackOutputsResourceErrorDart|CustomTimeouts(Success|Failure)Dart)$' -v .
```

Result: `PASS` (`ok github.com/pulumi-dart/integration_tests 6.692s` for the custom-timeout slice; stack-output/config subset also passing)

Additional validation:

```bash
go test -count=1 -run '^TestConstructNestedDart$' -v .
```

Result: `PASS` (`ok github.com/pulumi-dart/integration_tests 20.610s`)

```bash
go test -count=1 -run '^TestComponentProviderErrorInResourceRegistrationDart$' -v .
```

Result: `PASS` (`ok github.com/pulumi-dart/integration_tests 30.891s`)

```bash
go test -count=1 .
```

Result: `PASS` (`ok github.com/pulumi-dart/integration_tests 335.068s`)

Covered capabilities:

- basic program execution (`up/refresh/destroy`)
- config + secrets basics
- stack outputs
- stack references
- provider call flow
- construct/component flows
- stack output persistence on program/resource failure paths
- custom timeout success/failure behavior
- nested remote component construction with provider propagation
- component provider resource-error regression (no hang, expected diagnostics)
- registry fixture execution coverage
- policy-pack enforcement flows against Dart programs (advisory, mandatory, multi-pack)
- plugin installation/runtime option coverage (`python-uv`, `nodejs-pnpm`)
- automation API error-path fixture execution (upstream parity example)

## Gap Summary vs Node/Python/Go

## 1) Generator Flow (Critical)

Status: **In Progress**

Current validation snapshot (2026-02-27):

- `task generate:all`: **PASS** (gcp, google-native, aws, awsx, random).
- `task analyze:random`, `task analyze:aws`, `task analyze:gcp`: **0 issues** each.
- `task smoke:preview PACKAGE=random|aws|gcp`: **PASS**.
- `task verify:terraform` (opt-in): **PASS** (`terraform@6.0.1`, analyze 0 issues, smoke preview pass).
- Known warning class during generation for some schemas (`gcp`, `aws`, `random`): upstream schema emits deprecated provider-reference warnings (`/resources/pulumi:providers:<pkg>` vs `#/provider`); generation succeeds and this does not currently block SDK output.
- `go test ./... -run TestParameterizedDart -count=1 -v` (from `integration_tests`): **PASS** after aligning tests with generated package naming/layout (`lib/<pkg>.dart`, module entry files under `lib/<module>.dart` + `lib/src/<module>.dart`) and dynamic import rewrite in fixture sources.

Current behavior in Dart language host:

- `GeneratePackage` emits a public root library (`lib/<pkg>.dart`) plus module entry files (`lib/<module>.dart`) and implementation module exports (`lib/src/<module>.dart` + per-symbol files under `lib/src/<module>/`).
- root package access now uses module namespaces (for example `pkg.index.RandomPet(...)`) to reduce symbol collisions while still exposing typed constructors/functions.
- typed generation now covers resources/functions, named object/enum types, config getters, and typed args/results.
- nested collection mappings for named refs are generated for `List<T>` / `Map<String, T>` in args/results/config.
- schema binding path uses Pulumi `schema.BindSpec` when `loader_target` is provided, with permissive raw-schema fallback when loader resolution is unavailable.
- generated Dart doc comments now sanitize Pulumi HTML wrappers/markers (`<span pulumi-lang-*>`, `<!--Start/End PulumiCodeChooser -->`) while preserving readable markdown content.
- host-side schema pre-processing normalizes deprecated provider `$ref` values (`/resources/pulumi:providers:<pkg>` -> `#/provider`) before bind/parse.

Evidence:

- `pulumi-language-dart/main.go`:
  - `packageSchema` includes resources/functions/config/enums/object classes and typed property metadata
  - `GeneratePackage` writes root namespace + module export layout
  - generation emits typed `CustomResource` / `ComponentResource`, invoke wrappers, enums/object classes/config class, and collection encode/decode helpers
- `pulumi-language-dart/generate_pack_test.go`:
  - golden snapshot tests for generated public + module files
  - collection ref mapping coverage (`List`/`Map` of enum/object refs)
  - regression coverage for resource output-property name collisions with constructor parameters
- integration consumers now assert the root namespace + module export layout:
  - `integration_tests/parameterized_dart_test.go`
  - `integration_tests/integration_dart_test.go` (`TestPackageAddNamespaceDart`)
- `pulumi_generator` now has concrete docs/examples/tests for its builder:
  - `pulumi_generator/README.md` documents builder purpose and usage
  - `pulumi_generator/test/pulumi_generator_test.dart` validates generated extension output and no-op cases
  - `pulumi_generator/example/pulumi_generator_example.dart` replaced template scaffold content
- `integration_tests/integration_dart_test.go`:
  - `TestPackageAddNamespaceDart` now validates generated namespace SDK structure/content and compiles it via `dart test`

Impact:

- generated SDKs are now materially usable for typed SDK authoring flows, but still not full parity with mature Pulumi language generators
- provider developer and consumer ergonomics are incomplete

## 2) Language Host RPC Parity (High)

Status: **In Progress**

Dart host implements:

- `GetRequiredPlugins`
- `Run`
- `RunPlugin`
- `GetRequiredPackages`
- `GenerateProject`
- `GenerateProgram`
- `GeneratePackage`
- `Pack`
- `Handshake`
- `Cancel`
- `Link`

Remaining parity work in this area:

- add/port broader upstream integration tests that exercise all new RPC semantics against engine expectations

Impact:

- host method coverage is substantially improved
- remaining risk is behavioral drift without broader parity fixture coverage

## 3) Runtime Transform Pipeline (High)

Status: **In Progress**

Completed in current port slice:

- Implemented transform callback behavior for:
  - `registerTransform`
  - `registerStackInvokeTransformAsync`
- Wired `resourceTransforms` into resource registration request callbacks (guarded by monitor `supportsFeature("transforms")`).
- Added inheritance/propagation for `resourceTransforms` from parent resources.
- Added integration fixture + test coverage for v2 resource transform behavior:
  - `integration_tests/resource_transforms_v2/*`
  - `TestDartResourceTransformsV2`
- Added stack invoke transform registration API + integration fixture coverage:
  - `registerInvokeTransform` in `pulumi-dart/lib/src/deployment/stack.dart`
  - `integration_tests/invoke_transforms/*`
  - `TestDartInvokeTransforms`

Remaining gaps:

- Add negative feature-negotiation edge-path tests for invoke-transform support checks.
- Expand parity coverage against upstream transform failure/diagnostic cases.

Evidence:

- `pulumi-dart/lib/src/callback_server.dart`
- `pulumi-dart/lib/src/deployment/deployment.dart`
- `pulumi-dart/lib/src/resource/resource.dart`
- `pulumi-language-dart/rpc_transport_test.go`
- `integration_tests/transformations_simple_test.go`
- `integration_tests/resource_transforms_v2/bin/resource_transforms_v2_dart.dart`
- `integration_tests/invoke_transforms/bin/invoke_transforms_dart.dart`

Impact:

- modern resource transform pathways are now active; remaining risk is primarily coverage depth

## 4) Package Reference Plumbing (High)

Status: **Closed (slice complete)**

Completed:

- `call.dart` and `invoke.dart` now register packages with monitor and forward resolved `packageRef`.
- resource registration path now resolves and forwards `packageRef`.
- runtime package registration request conversion implemented via deployment models.

Evidence:

- `pulumi-dart/lib/src/deployment/call.dart`
- `pulumi-dart/lib/src/deployment/invoke.dart`
- `pulumi-dart/lib/src/deployment/deployment.dart`
- `pulumi-dart/lib/src/deployment/models.dart`
- `pulumi-dart/lib/src/monitor.dart`

Impact:

- parameterized package behaviors are now wired end-to-end in runtime paths

## 5) Resource Option Forwarding Drift (Medium)

Status: **Closed (slice complete)**

Completed:

- `ignoreChanges` is typed as `List<String>?` and forwarded into `RegisterResourceRequest.ignoreChanges`.

Evidence:

- `pulumi-dart/lib/src/resource/resource_options.dart`
- `pulumi-dart/lib/src/deployment/deployment.dart`

Impact:

- resource lifecycle behavior is aligned for `ignoreChanges` forwarding

## 6) Test Coverage Gaps (Medium)

Status: **Open**

Current issues:

- config-missing parity fixture/test is now ported (`config_missing`) and validates required-config failure behavior.
- parameterized SDK coverage now validates generated package structure, expected resource-class emissions, generated invoke symbol export, and live runtime semantics for generated resource/invoke wrappers (`pkg.Echo`, `pkg.doEcho`) in the parameterized fixture using pure parameterized plugin resolution (without local `pkg` provider mapping).
- namespace package-add flow now validates generated SDK structure and typed behavior for enum/object/config/args/result symbols in a non-testprovider schema, but does not yet validate live invoke/runtime semantics for generated functions.
- upstream integration name parity audit now reports `0` missing after adding the `DuplicateOutput` Dart fixture/test and aligning test-name ports (`CallFailures`, `EnumOutputs`, `ConvertTerraformProvider`).
- Dart now has first-class `automation` and `dynamic` SDK modules:
  - `package:pulumi/automation.dart` with `LocalWorkspace` + `Stack` CLI orchestration APIs and dedicated unit coverage.
  - `package:pulumi/dynamic.dart` with upstream-shaped provider/result models and `dynamic.Resource` `__provider` payload injection semantics with dedicated unit coverage.
- dynamic integration coverage is now live (not skip-only) for:
  - `TestDynamicProviderDart` (non-secret provider payload stays plain string)
  - `TestDynamicProviderSecretsDart` (`__provider` input/output secret-envelope semantics + expected output value)
- stack output collection now auto-registers `Stack.getOutputProperties()` during deployment finalization (while preserving manual `registerOutputs(...)` usage).
- runtime store/project resolution now honors `PULUMI_PROJECT`/`PULUMI_STACK` fallback (in addition to `PULUMI_NODEJS_*`) to keep config bag resolution aligned with language-host env injection.
- remaining hard gaps are now represented as explicit skipped Dart tests (instead of ignore-file-only drift) for:
  - `FailsOnImplicitDependencyCycles`
    - current note: direct Dart port attempts currently succeed unexpectedly in local validation; we need upstream-aligned fixture semantics or engine-level repro before unskipping.
- plugin debugger attach flow is now validated via StartDebugging event + advertised DAP config to avoid known connection-refused race in parallel attach timing.
- SDK test-surface parity audit is now scripted via `task parity:audit:sdk`:
  - upstream NodeJS/Python SDK topics considered: `120`
  - matched by Dart core topic: `120`
  - missing by topic: `0`
  - source/category summary now fully matched:
    - `nodejs/runtime`: 8/8
    - `nodejs/automation`: 3/3
    - `nodejs/provider`: 3/3
    - `nodejs/proto`: 1/1
    - `nodejs/root`: 9/9
    - `nodejs/cmd`: 2/2
    - `python/runtime`: 7/7
    - `python/root`: 21/21
    - `python/langhost`: 50/50
    - `python/provider`: 6/6
    - `python/dynamic`: 1/1
    - `python/automation`: 9/9
  - parity-closure additions in this cycle include runtime/coverage for:
    - source-position/stack-trace request metadata forwarding for register/read/invoke/call
    - first-class provider invoke/call reference semantics (`urn::id`)
    - remote-component provider resolution behavior
    - inheritance translation/type scenarios
    - invoke-future, marshal-failure, invalid-property-dependency, resource-thens behaviors
    - root-topic helpers/tests for `deprecated`, `type_token`, `utils`, and dynamic/provider/proto/init/cmd/workspace/config/isolation/project-settings topic coverage

Evidence:

- `integration_tests/parameterized/test/parameterized_test.dart`
- `integration_tests/parameterized_dart_test.go`
- `integration_tests/integration_dart_test.go`
- `integration_tests/package_add/namespace/*`
- `integration_tests/debugger_dart_test.go`
- `integration_tests/dynamic/dart/*`
- `integration_tests/dynamic/dart-secrets/*`
- `integration_tests/dynamic/pulumi-dart-provider-go/main.go`
- `integration_tests/upstream_dart_ports_test.go`
- `integration_tests/upstream_policy_plugin_automation_dart_test.go`
- `pulumi-dart/lib/src/deployment/stack.dart`
- `pulumi-dart/lib/src/deployment/deployment.dart`
- `pulumi-dart/lib/src/store/store.dart`
- `pulumi-dart/test/core/runtime/runtime_environment_settings_test.dart`
- `integration_tests/config_missing/*`
- `integration_tests/policy_dart/*`
- `integration_tests/plugin_install/*`
- `integration_tests/automation/error/*`
- `integration_tests/integration_dart_smoke_test.go`
- `integration_tests/stack_outputs_program_error/*`
- `integration_tests/stack_outputs_resource_error/*`
- `integration_tests/custom_timeouts/*`
- `integration_tests/construct_nested_component/*`
- `integration_tests/component_error_resource/*`
  - `scripts/sdk_parity_audit.sh`
  - `docs/sdk-parity-audit-ignore.txt`
  - `pulumi-dart/lib/src/source_position.dart`
  - `pulumi-dart/lib/src/deprecated.dart`
  - `pulumi-dart/lib/src/type_token.dart`
  - `pulumi-dart/lib/src/utils.dart`
- `pulumi-dart/lib/src/iterable.dart`
- `pulumi-dart/test/core/depends_on_parity_test.dart`
- `pulumi-dart/test/core/props_parity_test.dart`
- `pulumi-dart/test/core/registrations_parity_test.dart`
- `pulumi-dart/test/core/iterable_parity_test.dart`
 - `pulumi-dart/test/core/source_position_parity_test.dart`
 - `pulumi-dart/test/core/first_class_provider_parity_test.dart`
 - `pulumi-dart/test/core/first_class_provider_unknown_parity_test.dart`
 - `pulumi-dart/test/core/first_class_provider_invoke_parity_test.dart`
 - `pulumi-dart/test/core/remote_component_providers_parity_test.dart`
 - `pulumi-dart/test/core/inheritance_translation_parity_test.dart`
 - `pulumi-dart/test/core/inheritance_types_parity_test.dart`
 - `pulumi-dart/test/core/invoke_future_parity_test.dart`
 - `pulumi-dart/test/core/marshal_failure_parity_test.dart`
 - `pulumi-dart/test/core/resource_thens_parity_test.dart`
 - `pulumi-dart/test/core/invalid_property_dependency_parity_test.dart`
 - `pulumi-dart/test/core/types_parity_test.dart`
 - `pulumi-dart/test/core/broken_dynamic_provider_parity_test.dart`
 - `pulumi-dart/test/core/deprecated_parity_test.dart`
 - `pulumi-dart/test/core/type_token_parity_test.dart`
 - `pulumi-dart/test/core/utils_parity_test.dart`
 - `pulumi-dart/test/core/analyzer_parity_test.dart`
 - `pulumi-dart/test/core/schema_parity_test.dart`
 - `pulumi-dart/test/core/property_value_parity_test.dart`
 - `pulumi-dart/test/core/proto_parity_test.dart`
 - `pulumi-dart/test/core/init_parity_test.dart`
 - `pulumi-dart/test/core/cmd_parity_test.dart`
 - `pulumi-dart/test/core/error_parity_test.dart`
 - `pulumi-dart/test/core/local_workspace_parity_test.dart`
 - `pulumi-dart/test/core/remote_workspace_parity_test.dart`
 - `pulumi-dart/test/core/config_file_parity_test.dart`
 - `pulumi-dart/test/core/isolation_parity_test.dart`
 - `pulumi-dart/test/core/project_settings_parity_test.dart`
- `pulumi-dart/test/core/unwrap_parity_test.dart`
- `pulumi-dart/test/core/localized_global_state_parity_test.dart`

Impact:

- regressions/parity drift can hide in less-covered behavior

## 7) Coverage and Mutation Baseline (Current)

Status: **In Progress**

Latest local baseline snapshot (2026-12-24; see
`docs/pulumi-dart-parity-backlog.md`):

- `task test:coverage`: **PASS**
  - artifact: `packages/pulumi-dart/coverage/lcov.info` (gitignored)
  - aggregate line coverage: `89.02%` filtered (excludes generated
    `lib/src/pulumirpc/`); `58.17%` unfiltered
- `task test:mutation:dry:coverage`: **PASS (expected dry-run non-zero behavior handled by task)**
  - mutants found: `1299`
  - not covered by tests: `48`
  - report: `packages/pulumi-dart/mutation-test-report/mutation-test-report.html`

Current ratchet policy:

- baseline enforcement command: `task test:coverage:ratchet`
- baseline value: `29.27%` in `Taskfile.yml` (non-regression floor; current
  observed filtered coverage is `89.02%` — floor not yet raised)

Priority mutation hotspots:

1. `lib/src/deployment/deployment.dart` (369)
2. `lib/src/resource/resource.dart` (164)
3. `lib/src/callback_server.dart` (159)
4. `lib/src/serializer.dart` (142)
5. `lib/src/deserializer.dart` (109)

Backlog/reference document:

- `docs/pulumi-dart-parity-backlog.md`

## Reference Parity Targets (Upstream)

Methods implemented upstream (Node/Python/Go) that Dart should match:

- Node host: `GetRequiredPackages`, `Handshake`, `GenerateProject`, `GenerateProgram`, `GeneratePackage`, `Pack`, `Cancel`
- Python host: `GetRequiredPackages`, `Pack`, `GenerateProject`, `GenerateProgram`, `GeneratePackage`, `Handshake`, `Cancel`
- Go host: `GetRequiredPackages`, `GenerateProject`, `GenerateProgram`, `GeneratePackage`, `Pack`, `Handshake`, `Cancel`

Source files:

- `pulumi/sdk/nodejs/cmd/pulumi-language-nodejs/main.go`
- `pulumi/sdk/python/cmd/pulumi-language-python/main.go`
- `pulumi/sdk/go/pulumi-language-go/main.go`

## Tracking Checklist

## Milestone A: Host RPC Parity

- [x] Implement `GetRequiredPackages` in `pulumi-language-dart`
- [x] Implement `GenerateProject`
- [x] Implement `GenerateProgram`
- [x] Implement `Pack`
- [x] Implement `Handshake`
- [x] Implement `Cancel`
- [x] Add integration tests for each new RPC behavior

Exit criteria:

- Dart language host exports and passes parity tests for these RPCs.

## Milestone B: Generator MVP to Real SDK

- [x] Emit schema-driven resource and function stubs in generated package output.
- [x] Replace minimal `GeneratePackage` scaffold with schema-driven generation (MVP stub level)
- [x] Generate typed resources, input/output types, enums, config types (including collection ref mappings)
- [x] Produce usable top-level exports and package structure
- [x] Add generation workflow tests that validate generated symbol usage (not import-only)
- [x] Add golden/codegen tests against representative schemas
- [x] Replace `pulumi_generator` template scaffolding with concrete builder docs/example/tests
- [x] Validate with a real provider SDK beyond testprovider fixtures (`package_add/namespace` schema flow)

Exit criteria:

- Generated Dart SDKs are usable for real provider workflows beyond testprovider basics.

## Milestone C: Runtime Completeness

- [x] Implement callback server transform logic (`registerTransform`)
- [x] Implement stack invoke transform async path (`registerStackInvokeTransformAsync`)
- [x] Wire `resourceTransforms` and validate behavior parity with existing transformations
- [x] Implement package ref resolution and registration wiring end-to-end
- [x] Forward `ignoreChanges` and other missing lifecycle fields
- [x] Add dedicated invoke-transform integration coverage
- [x] Add negative feature-support tests for invoke transforms

Exit criteria:

- transform + packageRef + lifecycle options behave consistently with other Pulumi SDKs.

## Milestone D: Coverage and Drift Control

- [x] Port stack-output failure-path parity fixtures/tests (`stack_outputs_program_error`, `stack_outputs_resource_error`)
- [x] Port nested remote component parity fixture/test (`construct_nested_component`)
- [x] Port component-provider resource-error regression fixture/test (`component_error_resource`)
- [x] Remove legacy C# fixture artifacts after Dart parity ports landed
- [ ] Port missing upstream integration classes (CLI output/config/error/dynamic-provider edge cases)
- [x] Unskip/skiplift tests where feasible
- [x] Add CI matrix slices for Dart parity categories
- [x] Define a recurring parity audit against Node/Python/Go changes

Audit workflow:

- run `task parity:audit`
- script: `scripts/parity_audit.sh`
- intentional gap filter: `docs/parity-audit-ignore.txt`

Exit criteria:

- parity regressions are surfaced quickly and tracked automatically.

## Suggested Commit Slices (Atomic)

1. Host RPC parity primitives (`Handshake`, `Cancel`, `GetRequiredPackages`)
2. Project/program/package pipeline (`GenerateProject`, `GenerateProgram`, `Pack`)
3. Generator core implementation + golden tests
4. Runtime transform callbacks + `resourceTransforms` wiring
5. Package ref plumbing in `invoke/call/register`
6. Resource options forwarding fixes (`ignoreChanges` etc.)
7. Integration parity test ports and skip reductions

## Notes

- This file is intended to stay live and be updated per merged PR.
- Update "Last updated" and checkboxes with each parity slice.
