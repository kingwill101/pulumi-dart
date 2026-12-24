// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_version_annotations.dart';
import 'get_worker_version_assets.dart';
import 'get_worker_version_binding.dart';
import 'get_worker_version_cache_options.dart';
import 'get_worker_version_container.dart';
import 'get_worker_version_exports.dart';
import 'get_worker_version_limits.dart';
import 'get_worker_version_migrations.dart';
import 'get_worker_version_module.dart';
import 'get_worker_version_package_dependency.dart';
import 'get_worker_version_placement.dart';

/// Result data returned by getWorkerVersion.
class const GetWorkerVersionResult({
  /// Identifier.
  final String? accountId,

  /// Metadata about the version.
  final GetWorkerVersionAnnotations? annotations,

  /// Configuration for assets within a Worker.
  final GetWorkerVersionAssets? assets,
  final String? authorEmail,
  final String? authorId,
  final List<GetWorkerVersionBinding>? bindings,
  final GetWorkerVersionCacheOptions? cacheOptions,
  final String? compatibilityDate,
  final List<String>? compatibilityFlags,
  final List<GetWorkerVersionContainer>? containers,
  final String? createdOn,
  final Map<String, GetWorkerVersionExports>? exports,
  final String? id,

  /// Whether to include the `modules` property of the version in the response, which contains code and sourcemap content and may add several megabytes to the response size.
  /// Available values: "modules".
  final String? include,
  final GetWorkerVersionLimits? limits,
  final String? mainModule,
  final String? mainScriptBase64,
  final String? migrationTag,
  final GetWorkerVersionMigrations? migrations,
  final List<GetWorkerVersionModule>? modules,
  final int? number,
  final List<GetWorkerVersionPackageDependency>? packageDependencies,
  final GetWorkerVersionPlacement? placement,
  final String? source,
  final int? startupTimeMs,
  final List<String>? urls,
  final String? usageModel,

  /// Identifier for the version, which can be a UUID, a UUID prefix (minimum length 8), or the literal "latest" to operate on the most recently created version.
  final String? versionId,

  /// Identifier for the Worker, which can be ID or name.
  final String? workerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'annotations': ?annotations?.toMap(),
      'assets': ?assets?.toMap(),
      'authorEmail': ?authorEmail,
      'authorId': ?authorId,
      'bindings': ?switch (bindings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkerVersionBinding,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'cacheOptions': ?cacheOptions?.toMap(),
      'compatibilityDate': ?compatibilityDate,
      'compatibilityFlags': ?compatibilityFlags,
      'containers': ?switch (containers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkerVersionContainer,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createdOn': ?createdOn,
      'exports': ?switch (exports) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            GetWorkerVersionExports,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'include': ?include,
      'limits': ?limits?.toMap(),
      'mainModule': ?mainModule,
      'mainScriptBase64': ?mainScriptBase64,
      'migrationTag': ?migrationTag,
      'migrations': ?migrations?.toMap(),
      'modules': ?switch (modules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetWorkerVersionModule, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'number': ?number,
      'packageDependencies': ?switch (packageDependencies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkerVersionPackageDependency,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'placement': ?placement?.toMap(),
      'source': ?source,
      'startupTimeMs': ?startupTimeMs,
      'urls': ?urls,
      'usageModel': ?usageModel,
      'versionId': ?versionId,
      'workerId': ?workerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      annotations: pulumi.decodeNullableObject(
        map['annotations'],
        GetWorkerVersionAnnotations.fromMap,
      ),
      assets: pulumi.decodeNullableObject(
        map['assets'],
        GetWorkerVersionAssets.fromMap,
      ),
      authorEmail: pulumi.decodeOptional(
        map['authorEmail'],
        pulumi.decodeString,
      ),
      authorId: pulumi.decodeOptional(map['authorId'], pulumi.decodeString),
      bindings: pulumi.decodeOptional(
        map['bindings'],
        (value) =>
            pulumi.decodeObjectList(value, GetWorkerVersionBinding.fromMap),
      ),
      cacheOptions: pulumi.decodeNullableObject(
        map['cacheOptions'],
        GetWorkerVersionCacheOptions.fromMap,
      ),
      compatibilityDate: pulumi.decodeOptional(
        map['compatibilityDate'],
        pulumi.decodeString,
      ),
      compatibilityFlags: pulumi.decodeOptional(
        map['compatibilityFlags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containers: pulumi.decodeOptional(
        map['containers'],
        (value) =>
            pulumi.decodeObjectList(value, GetWorkerVersionContainer.fromMap),
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      exports: pulumi.decodeOptional(
        map['exports'],
        (value) =>
            pulumi.decodeObjectMap(value, GetWorkerVersionExports.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      include: pulumi.decodeOptional(map['include'], pulumi.decodeString),
      limits: pulumi.decodeNullableObject(
        map['limits'],
        GetWorkerVersionLimits.fromMap,
      ),
      mainModule: pulumi.decodeOptional(map['mainModule'], pulumi.decodeString),
      mainScriptBase64: pulumi.decodeOptional(
        map['mainScriptBase64'],
        pulumi.decodeString,
      ),
      migrationTag: pulumi.decodeOptional(
        map['migrationTag'],
        pulumi.decodeString,
      ),
      migrations: pulumi.decodeNullableObject(
        map['migrations'],
        GetWorkerVersionMigrations.fromMap,
      ),
      modules: pulumi.decodeOptional(
        map['modules'],
        (value) =>
            pulumi.decodeObjectList(value, GetWorkerVersionModule.fromMap),
      ),
      number: pulumi.decodeOptional(map['number'], pulumi.decodeInt),
      packageDependencies: pulumi.decodeOptional(
        map['packageDependencies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerVersionPackageDependency.fromMap,
        ),
      ),
      placement: pulumi.decodeNullableObject(
        map['placement'],
        GetWorkerVersionPlacement.fromMap,
      ),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      startupTimeMs: pulumi.decodeOptional(
        map['startupTimeMs'],
        pulumi.decodeInt,
      ),
      urls: pulumi.decodeOptional(
        map['urls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      usageModel: pulumi.decodeOptional(map['usageModel'], pulumi.decodeString),
      versionId: pulumi.decodeOptional(map['versionId'], pulumi.decodeString),
      workerId: pulumi.decodeOptional(map['workerId'], pulumi.decodeString),
    );
  }
}
