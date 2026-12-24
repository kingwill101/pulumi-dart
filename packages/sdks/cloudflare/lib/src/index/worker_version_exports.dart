// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_version_exports_cache.dart';

class const WorkerVersionExports({
  /// For `type: worker`: Cache override for this entrypoint. Overrides the Worker's
  /// global `cache_options.enabled` for this entrypoint only.
  final pulumi.Input<WorkerVersionExportsCache?>? cache,

  /// For `type: durable-object` and `state: created`: Name of the container (declared in the upload's
  /// `metadata.containers`) that backs this Durable Object. When
  /// set, the namespace is container-enabled. Valid only on live
  /// entries.
  ///
  /// For `state: expecting-transfer`: Name of the container (declared in the upload's
  /// `metadata.containers`) that backs this Durable Object once the
  /// transfer settles. Valid only on live entries.
  final pulumi.Input<String?>? container,

  /// For `state: renamed`: The destination class name. Must differ from the source class
  /// (the map key) and must be declared as a live (`created`) entry
  /// in the same `exports` map. Write-only: never present in GET
  /// responses.
  final pulumi.Input<String?>? renamedTo,

  /// For `state: created`: Live export. May be omitted; defaults to `created`.
  ///
  /// For `state: deleted`: Tombstone that deletes the namespace.
  ///
  /// For `state: renamed`: Tombstone that renames the namespace's class.
  ///
  /// For `state: transferred`: Tombstone that transfers the namespace to another script.
  ///
  /// For `state: expecting-transfer`: Target side of a two-phase transfer.
  /// Available values: "created", "deleted", "renamed", "transferred", "expecting-transfer".
  final pulumi.Input<String?>? state,

  /// For `type: durable-object` and `state: created`: Durable Object storage backend. `sqlite` is the recommended (and
  /// only) backend for new namespaces. `legacy-kv` is accepted only for
  /// a class whose namespace already exists as KV-backed; the `exports`
  /// flow never provisions a new `legacy-kv` namespace.
  ///
  /// For `type: durable-object` and `state: expecting-transfer`: Durable Object storage backend. `sqlite` is the recommended (and
  /// only) backend for new namespaces. `legacy-kv` is accepted only for
  /// a class whose namespace already exists as KV-backed; the `exports`
  /// flow never provisions a new `legacy-kv` namespace.
  /// Available values: "sqlite", "legacy-kv".
  final pulumi.Input<String?>? storage,

  /// For `state: expecting-transfer`: The source script name to receive the namespace from. Must be
  /// in the same account and dispatch-namespace context. Present on
  /// reads for `expecting-transfer` entries.
  final pulumi.Input<String?>? transferFrom,

  /// For `state: transferred`: The destination script name. Must be in the same account and
  /// the same dispatch-namespace context (or both non-dispatch).
  /// Cross-dispatch-namespace transfers are rejected. Write-only:
  /// never present in GET responses.
  final pulumi.Input<String?>? transferredTo,

  /// For `type: worker`: Marks this entry as a Worker entrypoint export.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cache':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerVersionExportsCache,
            Map<String, dynamic>
          >(cache, (value) => value.toMap()),
      'container': ?container,
      'renamedTo': ?renamedTo,
      'state': ?state,
      'storage': ?storage,
      'transferFrom': ?transferFrom,
      'transferredTo': ?transferredTo,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cache: pulumi.decodeOptionalObjectInput(
        map['cache'],
        WorkerVersionExportsCache.fromMap,
      ),
      container: pulumi.decodeOptionalInput(
        map['container'],
        pulumi.decodeString,
      ),
      renamedTo: pulumi.decodeOptionalInput(
        map['renamedTo'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      storage: pulumi.decodeOptionalInput(map['storage'], pulumi.decodeString),
      transferFrom: pulumi.decodeOptionalInput(
        map['transferFrom'],
        pulumi.decodeString,
      ),
      transferredTo: pulumi.decodeOptionalInput(
        map['transferredTo'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
