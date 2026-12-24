// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_version_annotations.dart';
import 'worker_version_assets.dart';
import 'worker_version_binding.dart';
import 'worker_version_cache_options.dart';
import 'worker_version_container.dart';
import 'worker_version_exports.dart';
import 'worker_version_limits.dart';
import 'worker_version_migrations.dart';
import 'worker_version_module.dart';
import 'worker_version_package_dependency.dart';
import 'worker_version_placement.dart';

/// {@template pulumi_index_worker_version_worker_version_args_doc}
/// The set of arguments for WorkerVersion.
/// {@endtemplate}
/// {@macro pulumi_index_worker_version_worker_version_args_doc}
class const WorkerVersionArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Metadata about the version.
  final pulumi.Input<WorkerVersionAnnotations?>? annotations,

  /// Configuration for assets within a Worker.
  final pulumi.Input<WorkerVersionAssets?>? assets,

  /// Bindings attached to the version, as an array of objects that
  /// each name themselves. A create or patch request can send
  /// `bindings` or `env`, and a read returns both. A request that
  /// sends both fails with error 10021.
  final pulumi.Input<List<WorkerVersionBinding>?>? bindings,

  /// Global CacheW configuration for the Worker. When caching is on,
  /// the platform provisions a `cloudflare.app` zone for the Worker.
  /// A `type: worker` entry in the `exports` map can override this
  /// value for a single entrypoint.
  final pulumi.Input<WorkerVersionCacheOptions?>? cacheOptions,

  /// Date indicating targeted support in the Workers runtime. Backwards incompatible fixes to the runtime following this date will not affect this Worker.
  final pulumi.Input<String?>? compatibilityDate,

  /// Enables or disables specific Workers runtime features, such as upcoming features or changes outside the `compatibilityDate`.
  ///
  /// Responses list only the flags this version sets explicitly and exclude behavior that `compatibilityDate` enables. Responses omit the field when the list is empty, so a missing field means the version sets zero flags.
  final pulumi.Input<List<String>?>? compatibilityFlags,

  /// List of containers attached to a Worker. Containers can only be attached to Durable Object classes of this Worker script.
  final pulumi.Input<List<WorkerVersionContainer>?>? containers,

  /// If true, a deployment will be created that sends 100% of traffic to the new version.
  final pulumi.Input<bool?>? deploy,

  /// Declarative exports for the version, including Durable Object
  /// classes (with their `storage` backend) and named Worker
  /// entrypoints. On reads, tombstoned lifecycle entries are
  /// omitted, so only live exports (`created` and
  /// `expecting-transfer`) are returned. `exports` and `migrations`
  /// are mutually exclusive on upload.
  final pulumi.Input<Map<String, WorkerVersionExports>?>? exports,

  /// Optional properties to include in the response. `modules` includes the `modules` property, which contains code and may add several megabytes to the response size. `modules,sourcemaps` also includes the version's source maps in `modules`.
  /// Available values: "modules", "modules,sourcemaps".
  final pulumi.Input<String?>? include,

  /// Resource limits enforced at runtime.
  final pulumi.Input<WorkerVersionLimits?>? limits,

  /// The name of the main module in the `modules` array (e.g. the name of the module that exports a `fetch` handler).
  final pulumi.Input<String?>? mainModule,

  /// Migrations for Durable Objects associated with the version. Migrations are applied when the version is deployed.
  final pulumi.Input<WorkerVersionMigrations?>? migrations,

  /// Code, sourcemaps, and other content used at runtime.
  ///
  /// Source maps use content type `application/source-map`. Responses include them only when requested with
  /// `include=modules,sourcemaps`. Workers stores the source map fields used to remap stack traces, so a returned
  /// source map is equivalent to the uploaded file but not byte-identical.
  ///
  /// This includes [`_headers`](https://developers.cloudflare.com/workers/static-assets/headers/#custom-headers) and
  /// [`_redirects`](https://developers.cloudflare.com/workers/static-assets/redirects/) files used to configure
  /// [Static Assets](https://developers.cloudflare.com/workers/static-assets/). `_headers` and `_redirects` files should be
  /// included as modules named `_headers` and `_redirects` with content type `text/plain`.
  final pulumi.Input<List<WorkerVersionModule>?>? modules,

  /// The list of npm packages that were installed and used when this Worker
  /// version was built.
  final pulumi.Input<List<WorkerVersionPackageDependency>?>?
  packageDependencies,

  /// Configuration for [Smart Placement](https://developers.cloudflare.com/workers/configuration/smart-placement). Specify mode='smart' for Smart Placement, or one of region/hostname/host.
  final pulumi.Input<WorkerVersionPlacement?>? placement,

  /// Usage model for the version.
  /// Available values: "standard", "bundled", "unbound".
  final pulumi.Input<String?>? usageModel,

  /// Identifier for the Worker, which can be ID or name.
  required final pulumi.Input<String> workerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'annotations':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerVersionAnnotations,
            Map<String, dynamic>
          >(annotations, (value) => value.toMap()),
      'assets':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerVersionAssets,
            Map<String, dynamic>
          >(assets, (value) => value.toMap()),
      'bindings':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerVersionBinding>,
            List<Map<String, dynamic>>
          >(
            bindings,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerVersionBinding,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cacheOptions':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerVersionCacheOptions,
            Map<String, dynamic>
          >(cacheOptions, (value) => value.toMap()),
      'compatibilityDate': ?compatibilityDate,
      'compatibilityFlags': ?compatibilityFlags,
      'containers':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerVersionContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerVersionContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deploy': ?deploy,
      'exports':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, WorkerVersionExports>,
            Map<String, Map<String, dynamic>>
          >(
            exports,
            (value) =>
                pulumi.Input.encodeMapValues<
                  WorkerVersionExports,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'include': ?include,
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerVersionLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'mainModule': ?mainModule,
      'migrations':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerVersionMigrations,
            Map<String, dynamic>
          >(migrations, (value) => value.toMap()),
      'modules':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerVersionModule>,
            List<Map<String, dynamic>>
          >(
            modules,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerVersionModule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'packageDependencies':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerVersionPackageDependency>,
            List<Map<String, dynamic>>
          >(
            packageDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerVersionPackageDependency,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'placement':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerVersionPlacement,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'usageModel': ?usageModel,
      'workerId': workerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      annotations: pulumi.decodeOptionalObjectInput(
        map['annotations'],
        WorkerVersionAnnotations.fromMap,
      ),
      assets: pulumi.decodeOptionalObjectInput(
        map['assets'],
        WorkerVersionAssets.fromMap,
      ),
      bindings: pulumi.decodeOptionalInput(
        map['bindings'],
        (value) => pulumi.decodeObjectList(value, WorkerVersionBinding.fromMap),
      ),
      cacheOptions: pulumi.decodeOptionalObjectInput(
        map['cacheOptions'],
        WorkerVersionCacheOptions.fromMap,
      ),
      compatibilityDate: pulumi.decodeOptionalInput(
        map['compatibilityDate'],
        pulumi.decodeString,
      ),
      compatibilityFlags: pulumi.decodeOptionalInput(
        map['compatibilityFlags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containers: pulumi.decodeOptionalInput(
        map['containers'],
        (value) =>
            pulumi.decodeObjectList(value, WorkerVersionContainer.fromMap),
      ),
      deploy: pulumi.decodeOptionalInput(map['deploy'], pulumi.decodeBool),
      exports: pulumi.decodeOptionalInput(
        map['exports'],
        (value) => pulumi.decodeObjectMap(value, WorkerVersionExports.fromMap),
      ),
      include: pulumi.decodeOptionalInput(map['include'], pulumi.decodeString),
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        WorkerVersionLimits.fromMap,
      ),
      mainModule: pulumi.decodeOptionalInput(
        map['mainModule'],
        pulumi.decodeString,
      ),
      migrations: pulumi.decodeOptionalObjectInput(
        map['migrations'],
        WorkerVersionMigrations.fromMap,
      ),
      modules: pulumi.decodeOptionalInput(
        map['modules'],
        (value) => pulumi.decodeObjectList(value, WorkerVersionModule.fromMap),
      ),
      packageDependencies: pulumi.decodeOptionalInput(
        map['packageDependencies'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkerVersionPackageDependency.fromMap,
        ),
      ),
      placement: pulumi.decodeOptionalObjectInput(
        map['placement'],
        WorkerVersionPlacement.fromMap,
      ),
      usageModel: pulumi.decodeOptionalInput(
        map['usageModel'],
        pulumi.decodeString,
      ),
      workerId: pulumi.decodeInput(map['workerId'], pulumi.decodeString),
    );
  }
}
