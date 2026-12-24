// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_versions_result_annotations.dart';
import 'get_worker_versions_result_assets.dart';
import 'get_worker_versions_result_binding.dart';
import 'get_worker_versions_result_cache_options.dart';
import 'get_worker_versions_result_container.dart';
import 'get_worker_versions_result_exports.dart';
import 'get_worker_versions_result_limits.dart';
import 'get_worker_versions_result_migrations.dart';
import 'get_worker_versions_result_module.dart';
import 'get_worker_versions_result_package_dependency.dart';
import 'get_worker_versions_result_placement.dart';

class const GetWorkerVersionsResult({
  /// Metadata about the version.
  required final pulumi.Input<GetWorkerVersionsResultAnnotations> annotations,

  /// Configuration for assets within a Worker.
  required final pulumi.Input<GetWorkerVersionsResultAssets> assets,

  /// Email of the user who created the version.
  required final pulumi.Input<String> authorEmail,

  /// Identifier of the user who created the version.
  required final pulumi.Input<String> authorId,

  /// Bindings attached to the version, as an array of objects that
  /// each name themselves. A create or patch request can send
  /// `bindings` or `env`, and a read returns both. A request that
  /// sends both fails with error 10021.
  required final pulumi.Input<List<GetWorkerVersionsResultBinding>> bindings,

  /// Global CacheW configuration for the Worker. When caching is on,
  /// the platform provisions a `cloudflare.app` zone for the Worker.
  /// A `type: worker` entry in the `exports` map can override this
  /// value for a single entrypoint.
  required final pulumi.Input<GetWorkerVersionsResultCacheOptions> cacheOptions,

  /// Date indicating targeted support in the Workers runtime. Backwards incompatible fixes to the runtime following this date will not affect this Worker.
  required final pulumi.Input<String> compatibilityDate,

  /// Flags that enable or disable certain features in the Workers runtime. Used to enable upcoming features or opt in or out of specific changes not included in a `compatibilityDate`.
  required final pulumi.Input<List<String>> compatibilityFlags,

  /// List of containers attached to a Worker. Containers can only be attached to Durable Object classes of this Worker script.
  required final pulumi.Input<List<GetWorkerVersionsResultContainer>>
  containers,

  /// When the version was created.
  required final pulumi.Input<String> createdOn,

  /// Declarative exports for the version, including Durable Object
  /// classes (with their `storage` backend) and named Worker
  /// entrypoints. On reads, tombstoned lifecycle entries are
  /// omitted, so only live exports (`created` and
  /// `expecting-transfer`) are returned. `exports` and `migrations`
  /// are mutually exclusive on upload.
  required final pulumi.Input<Map<String, GetWorkerVersionsResultExports>>
  exports,

  /// Version identifier.
  required final pulumi.Input<String> id,

  /// Resource limits enforced at runtime.
  required final pulumi.Input<GetWorkerVersionsResultLimits> limits,

  /// The name of the main module in the `modules` array (e.g. the name of the module that exports a `fetch` handler).
  required final pulumi.Input<String> mainModule,

  /// The base64-encoded main script content. This is only returned for service worker syntax workers (not ES modules).
  required final pulumi.Input<String> mainScriptBase64,

  /// Durable Object migration tag. Set when the version is deployed. Omitted if the version has not been deployed or the Worker does not use Durable Objects.
  required final pulumi.Input<String> migrationTag,

  /// Migrations for Durable Objects associated with the version. Migrations are applied when the version is deployed.
  required final pulumi.Input<GetWorkerVersionsResultMigrations> migrations,

  /// Code, sourcemaps, and other content used at runtime.
  ///
  /// This includes [`_headers`](https://developers.cloudflare.com/workers/static-assets/headers/#custom-headers) and
  /// [`_redirects`](https://developers.cloudflare.com/workers/static-assets/redirects/) files used to configure
  /// [Static Assets](https://developers.cloudflare.com/workers/static-assets/). `_headers` and `_redirects` files should be
  /// included as modules named `_headers` and `_redirects` with content type `text/plain`.
  required final pulumi.Input<List<GetWorkerVersionsResultModule>> modules,

  /// The integer version number, starting from one.
  required final pulumi.Input<int> number,

  /// The list of npm packages that were installed and used when this Worker
  /// version was built.
  required final pulumi.Input<List<GetWorkerVersionsResultPackageDependency>>
  packageDependencies,

  /// Configuration for [Smart Placement](https://developers.cloudflare.com/workers/configuration/smart-placement). Specify mode='smart' for Smart Placement, or one of region/hostname/host.
  required final pulumi.Input<GetWorkerVersionsResultPlacement> placement,

  /// The client used to create the version.
  required final pulumi.Input<String> source,

  /// Time in milliseconds spent on [Worker startup](https://developers.cloudflare.com/workers/platform/limits/#worker-startup-time).
  required final pulumi.Input<int> startupTimeMs,

  /// All routable URLs that always point to this version. Does not include alias URLs, since aliases can be updated to point to a different version.
  required final pulumi.Input<List<String>> urls,

  /// Usage model for the version.
  /// Available values: "standard", "bundled", "unbound".
  required final pulumi.Input<String> usageModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations':
          pulumi.Input.mapInputValue<
            GetWorkerVersionsResultAnnotations,
            Map<String, dynamic>
          >(annotations, (value) => value.toMap()),
      'assets':
          pulumi.Input.mapInputValue<
            GetWorkerVersionsResultAssets,
            Map<String, dynamic>
          >(assets, (value) => value.toMap()),
      'authorEmail': authorEmail,
      'authorId': authorId,
      'bindings':
          pulumi.Input.mapInputValue<
            List<GetWorkerVersionsResultBinding>,
            List<Map<String, dynamic>>
          >(
            bindings,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerVersionsResultBinding,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cacheOptions':
          pulumi.Input.mapInputValue<
            GetWorkerVersionsResultCacheOptions,
            Map<String, dynamic>
          >(cacheOptions, (value) => value.toMap()),
      'compatibilityDate': compatibilityDate,
      'compatibilityFlags': compatibilityFlags,
      'containers':
          pulumi.Input.mapInputValue<
            List<GetWorkerVersionsResultContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerVersionsResultContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdOn': createdOn,
      'exports':
          pulumi.Input.mapInputValue<
            Map<String, GetWorkerVersionsResultExports>,
            Map<String, Map<String, dynamic>>
          >(
            exports,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetWorkerVersionsResultExports,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'limits':
          pulumi.Input.mapInputValue<
            GetWorkerVersionsResultLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'mainModule': mainModule,
      'mainScriptBase64': mainScriptBase64,
      'migrationTag': migrationTag,
      'migrations':
          pulumi.Input.mapInputValue<
            GetWorkerVersionsResultMigrations,
            Map<String, dynamic>
          >(migrations, (value) => value.toMap()),
      'modules':
          pulumi.Input.mapInputValue<
            List<GetWorkerVersionsResultModule>,
            List<Map<String, dynamic>>
          >(
            modules,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerVersionsResultModule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'number': number,
      'packageDependencies':
          pulumi.Input.mapInputValue<
            List<GetWorkerVersionsResultPackageDependency>,
            List<Map<String, dynamic>>
          >(
            packageDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerVersionsResultPackageDependency,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'placement':
          pulumi.Input.mapInputValue<
            GetWorkerVersionsResultPlacement,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'source': source,
      'startupTimeMs': startupTimeMs,
      'urls': urls,
      'usageModel': usageModel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeObjectInput(
        map['annotations'],
        GetWorkerVersionsResultAnnotations.fromMap,
      ),
      assets: pulumi.decodeObjectInput(
        map['assets'],
        GetWorkerVersionsResultAssets.fromMap,
      ),
      authorEmail: pulumi.decodeInput(map['authorEmail'], pulumi.decodeString),
      authorId: pulumi.decodeInput(map['authorId'], pulumi.decodeString),
      bindings: pulumi.decodeInput(
        map['bindings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerVersionsResultBinding.fromMap,
        ),
      ),
      cacheOptions: pulumi.decodeObjectInput(
        map['cacheOptions'],
        GetWorkerVersionsResultCacheOptions.fromMap,
      ),
      compatibilityDate: pulumi.decodeInput(
        map['compatibilityDate'],
        pulumi.decodeString,
      ),
      compatibilityFlags: pulumi.decodeInput(
        map['compatibilityFlags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containers: pulumi.decodeInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerVersionsResultContainer.fromMap,
        ),
      ),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      exports: pulumi.decodeInput(
        map['exports'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetWorkerVersionsResultExports.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      limits: pulumi.decodeObjectInput(
        map['limits'],
        GetWorkerVersionsResultLimits.fromMap,
      ),
      mainModule: pulumi.decodeInput(map['mainModule'], pulumi.decodeString),
      mainScriptBase64: pulumi.decodeInput(
        map['mainScriptBase64'],
        pulumi.decodeString,
      ),
      migrationTag: pulumi.decodeInput(
        map['migrationTag'],
        pulumi.decodeString,
      ),
      migrations: pulumi.decodeObjectInput(
        map['migrations'],
        GetWorkerVersionsResultMigrations.fromMap,
      ),
      modules: pulumi.decodeInput(
        map['modules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerVersionsResultModule.fromMap,
        ),
      ),
      number: pulumi.decodeInput(map['number'], pulumi.decodeInt),
      packageDependencies: pulumi.decodeInput(
        map['packageDependencies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerVersionsResultPackageDependency.fromMap,
        ),
      ),
      placement: pulumi.decodeObjectInput(
        map['placement'],
        GetWorkerVersionsResultPlacement.fromMap,
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      startupTimeMs: pulumi.decodeInput(map['startupTimeMs'], pulumi.decodeInt),
      urls: pulumi.decodeInput(
        map['urls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      usageModel: pulumi.decodeInput(map['usageModel'], pulumi.decodeString),
    );
  }
}
