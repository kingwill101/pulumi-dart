// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_scripts_result_cache_options.dart';
import 'get_workers_scripts_result_exports.dart';
import 'get_workers_scripts_result_named_handler.dart';
import 'get_workers_scripts_result_observability.dart';
import 'get_workers_scripts_result_placement.dart';
import 'get_workers_scripts_result_route.dart';
import 'get_workers_scripts_result_tail_consumer.dart';

class const GetWorkersScriptsResult({
  /// Global CacheW configuration for the Worker. When caching is on,
  /// the platform provisions a `cloudflare.app` zone for the Worker.
  /// A `type: worker` entry in the `exports` map can override this
  /// value for a single entrypoint.
  required final pulumi.Input<GetWorkersScriptsResultCacheOptions> cacheOptions,

  /// Date indicating targeted support in the Workers runtime. Backwards incompatible fixes to the runtime following this date will not affect this Worker.
  required final pulumi.Input<String> compatibilityDate,

  /// Flags that enable or disable certain features in the Workers runtime. Used to enable upcoming features or opt in or out of specific changes not included in a `compatibilityDate`.
  required final pulumi.Input<List<String>> compatibilityFlags,

  /// When the script was created.
  required final pulumi.Input<String> createdOn,

  /// Hashed script content, can be used in a If-None-Match header when updating.
  required final pulumi.Input<String> etag,

  /// Declarative exports for the Worker's most recent version,
  /// including Durable Object classes (with their `storage`
  /// backend) and named Worker entrypoints. Tombstoned lifecycle
  /// entries are omitted, so only live exports (`created` and
  /// `expecting-transfer`) are returned.
  required final pulumi.Input<Map<String, GetWorkersScriptsResultExports>>
  exports,

  /// The names of handlers exported as part of the default export.
  required final pulumi.Input<List<String>> handlers,

  /// Whether a Worker contains assets.
  required final pulumi.Input<bool> hasAssets,

  /// Whether a Worker contains modules.
  required final pulumi.Input<bool> hasModules,

  /// The name used to identify the script.
  required final pulumi.Input<String> id,

  /// The client most recently used to deploy this Worker.
  required final pulumi.Input<String> lastDeployedFrom,

  /// Whether Logpush is turned on for the Worker.
  required final pulumi.Input<bool> logpush,

  /// The tag of the Durable Object migration that was most recently applied for this Worker.
  required final pulumi.Input<String> migrationTag,

  /// When the script was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// Named exports, such as Durable Object class implementations and named entrypoints.
  required final pulumi.Input<List<GetWorkersScriptsResultNamedHandler>>
  namedHandlers,

  /// Observability settings for the Worker.
  required final pulumi.Input<GetWorkersScriptsResultObservability>
  observability,

  /// Configuration for [Smart Placement](https://developers.cloudflare.com/workers/configuration/smart-placement). Specify mode='smart' for Smart Placement, or one of region/hostname/host.
  required final pulumi.Input<GetWorkersScriptsResultPlacement> placement,

  /// Available values: "smart", "targeted".
  required final pulumi.Input<String> placementMode,

  /// Available values: "SUCCESS", "UNSUPPORTED*APPLICATION", "INSUFFICIENT*INVOCATIONS".
  required final pulumi.Input<String> placementStatus,

  /// Routes associated with the Worker.
  required final pulumi.Input<List<GetWorkersScriptsResultRoute>> routes,

  /// The immutable ID of the script.
  required final pulumi.Input<String> tag,

  /// Tags associated with the Worker.
  required final pulumi.Input<List<String>> tags,

  /// List of Workers that will consume logs from the attached Worker.
  required final pulumi.Input<List<GetWorkersScriptsResultTailConsumer>>
  tailConsumers,

  /// Usage model for the Worker invocations.
  /// Available values: "standard", "bundled", "unbound".
  required final pulumi.Input<String> usageModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheOptions':
          pulumi.Input.mapInputValue<
            GetWorkersScriptsResultCacheOptions,
            Map<String, dynamic>
          >(cacheOptions, (value) => value.toMap()),
      'compatibilityDate': compatibilityDate,
      'compatibilityFlags': compatibilityFlags,
      'createdOn': createdOn,
      'etag': etag,
      'exports':
          pulumi.Input.mapInputValue<
            Map<String, GetWorkersScriptsResultExports>,
            Map<String, Map<String, dynamic>>
          >(
            exports,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetWorkersScriptsResultExports,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'handlers': handlers,
      'hasAssets': hasAssets,
      'hasModules': hasModules,
      'id': id,
      'lastDeployedFrom': lastDeployedFrom,
      'logpush': logpush,
      'migrationTag': migrationTag,
      'modifiedOn': modifiedOn,
      'namedHandlers':
          pulumi.Input.mapInputValue<
            List<GetWorkersScriptsResultNamedHandler>,
            List<Map<String, dynamic>>
          >(
            namedHandlers,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkersScriptsResultNamedHandler,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'observability':
          pulumi.Input.mapInputValue<
            GetWorkersScriptsResultObservability,
            Map<String, dynamic>
          >(observability, (value) => value.toMap()),
      'placement':
          pulumi.Input.mapInputValue<
            GetWorkersScriptsResultPlacement,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'placementMode': placementMode,
      'placementStatus': placementStatus,
      'routes':
          pulumi.Input.mapInputValue<
            List<GetWorkersScriptsResultRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkersScriptsResultRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tag': tag,
      'tags': tags,
      'tailConsumers':
          pulumi.Input.mapInputValue<
            List<GetWorkersScriptsResultTailConsumer>,
            List<Map<String, dynamic>>
          >(
            tailConsumers,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkersScriptsResultTailConsumer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'usageModel': usageModel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheOptions: pulumi.decodeObjectInput(
        map['cacheOptions'],
        GetWorkersScriptsResultCacheOptions.fromMap,
      ),
      compatibilityDate: pulumi.decodeInput(
        map['compatibilityDate'],
        pulumi.decodeString,
      ),
      compatibilityFlags: pulumi.decodeInput(
        map['compatibilityFlags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      exports: pulumi.decodeInput(
        map['exports'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetWorkersScriptsResultExports.fromMap,
        ),
      ),
      handlers: pulumi.decodeInput(
        map['handlers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hasAssets: pulumi.decodeInput(map['hasAssets'], pulumi.decodeBool),
      hasModules: pulumi.decodeInput(map['hasModules'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lastDeployedFrom: pulumi.decodeInput(
        map['lastDeployedFrom'],
        pulumi.decodeString,
      ),
      logpush: pulumi.decodeInput(map['logpush'], pulumi.decodeBool),
      migrationTag: pulumi.decodeInput(
        map['migrationTag'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      namedHandlers: pulumi.decodeInput(
        map['namedHandlers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkersScriptsResultNamedHandler.fromMap,
        ),
      ),
      observability: pulumi.decodeObjectInput(
        map['observability'],
        GetWorkersScriptsResultObservability.fromMap,
      ),
      placement: pulumi.decodeObjectInput(
        map['placement'],
        GetWorkersScriptsResultPlacement.fromMap,
      ),
      placementMode: pulumi.decodeInput(
        map['placementMode'],
        pulumi.decodeString,
      ),
      placementStatus: pulumi.decodeInput(
        map['placementStatus'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkersScriptsResultRoute.fromMap,
        ),
      ),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tailConsumers: pulumi.decodeInput(
        map['tailConsumers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkersScriptsResultTailConsumer.fromMap,
        ),
      ),
      usageModel: pulumi.decodeInput(map['usageModel'], pulumi.decodeString),
    );
  }
}
