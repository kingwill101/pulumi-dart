// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_script_annotations.dart';
import 'worker_script_assets.dart';
import 'worker_script_binding.dart';
import 'worker_script_cache_options.dart';
import 'worker_script_code_update_strategy.dart';
import 'worker_script_exports.dart';
import 'worker_script_files.dart';
import 'worker_script_limits.dart';
import 'worker_script_migrations.dart';
import 'worker_script_named_handler.dart';
import 'worker_script_observability.dart';
import 'worker_script_package_dependency.dart';
import 'worker_script_placement.dart';
import 'worker_script_tail_consumer.dart';

/// Input properties used for looking up and filtering WorkerScript resources.
class const WorkerScriptState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Annotations for the version created by this upload.
  final pulumi.Input<WorkerScriptAnnotations?>? annotations,

  /// Configuration for assets within a Worker.
  final pulumi.Input<WorkerScriptAssets?>? assets,

  /// List of bindings attached to a Worker. You can find more about bindings on our docs: https://developers.cloudflare.com/workers/configuration/multipart-upload-metadata/#bindings.
  final pulumi.Input<List<WorkerScriptBinding>?>? bindings,

  /// When set to "strict", the upload will fail with error 10057 if any `inherit` type bindings cannot be resolved against the latest uploaded version of the Worker, which may not be the deployed version. Without this, unresolvable inherit bindings are silently dropped.
  /// Available values: "strict".
  final pulumi.Input<String?>? bindingsInherit,

  /// Name of the uploaded file that contains the script (e.g. the file adding a listener to the `fetch` event). Indicates a `service worker syntax` Worker.
  final pulumi.Input<String?>? bodyPart,

  /// Global CacheW configuration for the Worker. When caching is on,
  /// the platform provisions a `cloudflare.app` zone for the Worker.
  /// A `type: worker` entry in the `exports` map can override this
  /// value for a single entrypoint.
  final pulumi.Input<WorkerScriptCacheOptions?>? cacheOptions,

  /// Choose whether to apply Durable Object code updates immediately or defer them. When omitted, the default strategy applies.
  final pulumi.Input<WorkerScriptCodeUpdateStrategy?>? codeUpdateStrategy,

  /// Date indicating targeted support in the Workers runtime. Backwards incompatible fixes to the runtime following this date will not affect this Worker.
  final pulumi.Input<String?>? compatibilityDate,

  /// Flags that enable or disable certain features in the Workers runtime. Used to enable upcoming features or opt in or out of specific changes not included in a `compatibilityDate`.
  final pulumi.Input<List<String>?>? compatibilityFlags,

  /// Module or Service Worker contents of the Worker. Conflicts with `contentFile`.
  final pulumi.Input<String?>? content,

  /// Path to a file containing the Module or Service Worker contents of the Worker. Conflicts with `content`. Must be paired with `contentSha256`.
  final pulumi.Input<String?>? contentFile,

  /// SHA-256 hash of the Worker contents. Used to trigger updates when source code changes. Must be provided when `contentFile` is specified.
  final pulumi.Input<String?>? contentSha256,

  /// Content-Type of the Worker. Required if uploading a non-JavaScript Worker (e.g. "text/x-python").
  final pulumi.Input<String?>? contentType,

  /// When the script was created.
  final pulumi.Input<String?>? createdOn,

  /// Hashed script content, can be used in a If-None-Match header when updating.
  final pulumi.Input<String?>? etag,

  /// Per-entrypoint export configuration. Keys are the export names; values describe the entrypoint's kind and per-entrypoint cache behavior.
  final pulumi.Input<Map<String, WorkerScriptExports>?>? exports,

  /// Additional modules and data files to include in the multipart Worker upload. Map keys are multipart part names referenced by binding `part` values and module imports.
  final pulumi.Input<Map<String, WorkerScriptFiles>?>? files,

  /// If true, delete the Worker even when other Workers still reference it. Service bindings in those Workers may be left broken. Durable Object namespaces implemented by the deleted Worker are deleted even if other Workers reference them.
  final pulumi.Input<bool?>? force,

  /// The names of handlers exported as part of the default export.
  final pulumi.Input<List<String>?>? handlers,

  /// Whether a Worker contains assets.
  final pulumi.Input<bool?>? hasAssets,

  /// Whether a Worker contains modules.
  final pulumi.Input<bool?>? hasModules,

  /// Retain assets which exist for a previously uploaded Worker version; used in lieu of providing a completion token. An explicit `assets` upload takes precedence over `keepAssets`.
  final pulumi.Input<bool?>? keepAssets,

  /// List of binding types to keep from previous_upload.
  final pulumi.Input<List<String>?>? keepBindings,

  /// The client most recently used to deploy this Worker.
  final pulumi.Input<String?>? lastDeployedFrom,

  /// Limits to apply for this Worker.
  final pulumi.Input<WorkerScriptLimits?>? limits,

  /// Whether Logpush is turned on for the Worker.
  final pulumi.Input<bool?>? logpush,

  /// Name of the uploaded file that contains the main module (e.g. the file exporting a `fetch` handler). Indicates a `module syntax` Worker.
  final pulumi.Input<String?>? mainModule,

  /// The tag of the Durable Object migration that was most recently applied for this Worker.
  final pulumi.Input<String?>? migrationTag,

  /// Migrations to apply for Durable Objects associated with this Worker.
  final pulumi.Input<WorkerScriptMigrations?>? migrations,

  /// When the script was last modified.
  final pulumi.Input<String?>? modifiedOn,

  /// Named exports, such as Durable Object class implementations and named entrypoints.
  final pulumi.Input<List<WorkerScriptNamedHandler>?>? namedHandlers,

  /// Observability settings for the Worker.
  final pulumi.Input<WorkerScriptObservability?>? observability,

  /// The list of npm packages that were installed and used when this Worker was built.
  final pulumi.Input<List<WorkerScriptPackageDependency>?>? packageDependencies,

  /// Configuration for [Smart Placement](https://developers.cloudflare.com/workers/configuration/smart-placement). Specify mode='smart' for Smart Placement, or mode='targeted' with one target for targeted placement. The top-level region, hostname and host are not supported.
  final pulumi.Input<WorkerScriptPlacement?>? placement,

  /// Available values: "smart", "targeted".
  final pulumi.Input<String?>? placementMode,

  /// Available values: "SUCCESS", "UNSUPPORTED*APPLICATION", "INSUFFICIENT*INVOCATIONS".
  final pulumi.Input<String?>? placementStatus,

  /// Name of the script, used in URLs and route configuration.
  final pulumi.Input<String?>? scriptName,
  final pulumi.Input<int?>? startupTimeMs,

  /// List of Workers that will consume logs from the attached Worker.
  final pulumi.Input<List<WorkerScriptTailConsumer>?>? tailConsumers,

  /// Usage model for the Worker invocations.
  /// Available values: "standard", "bundled", "unbound".
  final pulumi.Input<String?>? usageModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'annotations':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerScriptAnnotations,
            Map<String, dynamic>
          >(annotations, (value) => value.toMap()),
      'assets':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerScriptAssets,
            Map<String, dynamic>
          >(assets, (value) => value.toMap()),
      'bindings':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerScriptBinding>,
            List<Map<String, dynamic>>
          >(
            bindings,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerScriptBinding,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bindingsInherit': ?bindingsInherit,
      'bodyPart': ?bodyPart,
      'cacheOptions':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerScriptCacheOptions,
            Map<String, dynamic>
          >(cacheOptions, (value) => value.toMap()),
      'codeUpdateStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerScriptCodeUpdateStrategy,
            Map<String, dynamic>
          >(codeUpdateStrategy, (value) => value.toMap()),
      'compatibilityDate': ?compatibilityDate,
      'compatibilityFlags': ?compatibilityFlags,
      'content': ?content,
      'contentFile': ?contentFile,
      'contentSha256': ?contentSha256,
      'contentType': ?contentType,
      'createdOn': ?createdOn,
      'etag': ?etag,
      'exports':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, WorkerScriptExports>,
            Map<String, Map<String, dynamic>>
          >(
            exports,
            (value) =>
                pulumi.Input.encodeMapValues<
                  WorkerScriptExports,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'files':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, WorkerScriptFiles>,
            Map<String, Map<String, dynamic>>
          >(
            files,
            (value) =>
                pulumi.Input.encodeMapValues<
                  WorkerScriptFiles,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'force': ?force,
      'handlers': ?handlers,
      'hasAssets': ?hasAssets,
      'hasModules': ?hasModules,
      'keepAssets': ?keepAssets,
      'keepBindings': ?keepBindings,
      'lastDeployedFrom': ?lastDeployedFrom,
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerScriptLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'logpush': ?logpush,
      'mainModule': ?mainModule,
      'migrationTag': ?migrationTag,
      'migrations':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerScriptMigrations,
            Map<String, dynamic>
          >(migrations, (value) => value.toMap()),
      'modifiedOn': ?modifiedOn,
      'namedHandlers':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerScriptNamedHandler>,
            List<Map<String, dynamic>>
          >(
            namedHandlers,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerScriptNamedHandler,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'observability':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerScriptObservability,
            Map<String, dynamic>
          >(observability, (value) => value.toMap()),
      'packageDependencies':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerScriptPackageDependency>,
            List<Map<String, dynamic>>
          >(
            packageDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerScriptPackageDependency,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'placement':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerScriptPlacement,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'placementMode': ?placementMode,
      'placementStatus': ?placementStatus,
      'scriptName': ?scriptName,
      'startupTimeMs': ?startupTimeMs,
      'tailConsumers':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerScriptTailConsumer>,
            List<Map<String, dynamic>>
          >(
            tailConsumers,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerScriptTailConsumer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'usageModel': ?usageModel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      annotations: pulumi.decodeOptionalObjectInput(
        map['annotations'],
        WorkerScriptAnnotations.fromMap,
      ),
      assets: pulumi.decodeOptionalObjectInput(
        map['assets'],
        WorkerScriptAssets.fromMap,
      ),
      bindings: pulumi.decodeOptionalInput(
        map['bindings'],
        (value) => pulumi.decodeObjectList(value, WorkerScriptBinding.fromMap),
      ),
      bindingsInherit: pulumi.decodeOptionalInput(
        map['bindingsInherit'],
        pulumi.decodeString,
      ),
      bodyPart: pulumi.decodeOptionalInput(
        map['bodyPart'],
        pulumi.decodeString,
      ),
      cacheOptions: pulumi.decodeOptionalObjectInput(
        map['cacheOptions'],
        WorkerScriptCacheOptions.fromMap,
      ),
      codeUpdateStrategy: pulumi.decodeOptionalObjectInput(
        map['codeUpdateStrategy'],
        WorkerScriptCodeUpdateStrategy.fromMap,
      ),
      compatibilityDate: pulumi.decodeOptionalInput(
        map['compatibilityDate'],
        pulumi.decodeString,
      ),
      compatibilityFlags: pulumi.decodeOptionalInput(
        map['compatibilityFlags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      contentFile: pulumi.decodeOptionalInput(
        map['contentFile'],
        pulumi.decodeString,
      ),
      contentSha256: pulumi.decodeOptionalInput(
        map['contentSha256'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      exports: pulumi.decodeOptionalInput(
        map['exports'],
        (value) => pulumi.decodeObjectMap(value, WorkerScriptExports.fromMap),
      ),
      files: pulumi.decodeOptionalInput(
        map['files'],
        (value) => pulumi.decodeObjectMap(value, WorkerScriptFiles.fromMap),
      ),
      force: pulumi.decodeOptionalInput(map['force'], pulumi.decodeBool),
      handlers: pulumi.decodeOptionalInput(
        map['handlers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hasAssets: pulumi.decodeOptionalInput(
        map['hasAssets'],
        pulumi.decodeBool,
      ),
      hasModules: pulumi.decodeOptionalInput(
        map['hasModules'],
        pulumi.decodeBool,
      ),
      keepAssets: pulumi.decodeOptionalInput(
        map['keepAssets'],
        pulumi.decodeBool,
      ),
      keepBindings: pulumi.decodeOptionalInput(
        map['keepBindings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastDeployedFrom: pulumi.decodeOptionalInput(
        map['lastDeployedFrom'],
        pulumi.decodeString,
      ),
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        WorkerScriptLimits.fromMap,
      ),
      logpush: pulumi.decodeOptionalInput(map['logpush'], pulumi.decodeBool),
      mainModule: pulumi.decodeOptionalInput(
        map['mainModule'],
        pulumi.decodeString,
      ),
      migrationTag: pulumi.decodeOptionalInput(
        map['migrationTag'],
        pulumi.decodeString,
      ),
      migrations: pulumi.decodeOptionalObjectInput(
        map['migrations'],
        WorkerScriptMigrations.fromMap,
      ),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      namedHandlers: pulumi.decodeOptionalInput(
        map['namedHandlers'],
        (value) =>
            pulumi.decodeObjectList(value, WorkerScriptNamedHandler.fromMap),
      ),
      observability: pulumi.decodeOptionalObjectInput(
        map['observability'],
        WorkerScriptObservability.fromMap,
      ),
      packageDependencies: pulumi.decodeOptionalInput(
        map['packageDependencies'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkerScriptPackageDependency.fromMap,
        ),
      ),
      placement: pulumi.decodeOptionalObjectInput(
        map['placement'],
        WorkerScriptPlacement.fromMap,
      ),
      placementMode: pulumi.decodeOptionalInput(
        map['placementMode'],
        pulumi.decodeString,
      ),
      placementStatus: pulumi.decodeOptionalInput(
        map['placementStatus'],
        pulumi.decodeString,
      ),
      scriptName: pulumi.decodeOptionalInput(
        map['scriptName'],
        pulumi.decodeString,
      ),
      startupTimeMs: pulumi.decodeOptionalInput(
        map['startupTimeMs'],
        pulumi.decodeInt,
      ),
      tailConsumers: pulumi.decodeOptionalInput(
        map['tailConsumers'],
        (value) =>
            pulumi.decodeObjectList(value, WorkerScriptTailConsumer.fromMap),
      ),
      usageModel: pulumi.decodeOptionalInput(
        map['usageModel'],
        pulumi.decodeString,
      ),
    );
  }
}
