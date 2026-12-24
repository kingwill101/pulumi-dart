// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_scripts_result_exports_cache.dart';

class const GetWorkersScriptsResultExports({
  /// For `type: worker`: Cache override for this entrypoint. Overrides the Worker's
  /// global `cache_options.enabled` for this entrypoint only.
  required final pulumi.Input<GetWorkersScriptsResultExportsCache> cache,

  /// Destination class name for a `state: renamed` tombstone. The
  /// target must appear as a live (`created`) entry in the same
  /// `exports` map. Write-only: never present in GET responses.
  required final pulumi.Input<String> renamedTo,

  /// For `state: created`: Live export. May be omitted; defaults to `created`.
  required final pulumi.Input<String> state,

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
  required final pulumi.Input<String> storage,

  /// For `state: expecting-transfer`: The source script name to receive the namespace from. Must be
  /// in the same account and dispatch-namespace context. Present on
  /// reads for `expecting-transfer` entries.
  required final pulumi.Input<String> transferFrom,

  /// For `state: transferred`: The destination script name. Must be in the same account and
  /// the same dispatch-namespace context (or both non-dispatch).
  /// Cross-dispatch-namespace transfers are rejected. Write-only:
  /// never present in GET responses.
  required final pulumi.Input<String> transferredTo,

  /// For `type: worker`: Marks this entry as a Worker entrypoint export.
  ///
  /// For `type: durable-object`: Marks this entry as a Durable Object export.
  /// Available values: "worker", "durable-object".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cache':
          pulumi.Input.mapInputValue<
            GetWorkersScriptsResultExportsCache,
            Map<String, dynamic>
          >(cache, (value) => value.toMap()),
      'renamedTo': renamedTo,
      'state': state,
      'storage': storage,
      'transferFrom': transferFrom,
      'transferredTo': transferredTo,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cache: pulumi.decodeObjectInput(
        map['cache'],
        GetWorkersScriptsResultExportsCache.fromMap,
      ),
      renamedTo: pulumi.decodeInput(map['renamedTo'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      storage: pulumi.decodeInput(map['storage'], pulumi.decodeString),
      transferFrom: pulumi.decodeInput(
        map['transferFrom'],
        pulumi.decodeString,
      ),
      transferredTo: pulumi.decodeInput(
        map['transferredTo'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
