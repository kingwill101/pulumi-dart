// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_versions_result_exports_cache.dart';

class const GetWorkerVersionsResultExports({
  /// Cache override for this entrypoint. It applies only to
  /// `type: worker` entries and overrides the Worker's global
  /// `cache_options.enabled` for that entrypoint.
  required final pulumi.Input<GetWorkerVersionsResultExportsCache> cache,

  /// Destination class name for a `state: renamed` tombstone. The
  /// target must appear as a live (`created`) entry in the same
  /// `exports` map. Write-only: never present in GET responses.
  required final pulumi.Input<String> renamedTo,

  /// Lifecycle state of the export entry. Defaults to `created`
  /// (a normal, live export) when omitted.
  required final pulumi.Input<String> state,

  /// Storage backend for a `type: durable-object` export. Required
  /// for live Durable Object entries (`created` and
  /// `expecting-transfer`). `sqlite` selects SQLite-backed storage;
  /// `legacy-kv` selects the legacy key-value storage.
  /// Available values: "sqlite", "legacy-kv".
  required final pulumi.Input<String> storage,

  /// Source script for a `state: expecting-transfer` entry. The
  /// namespace on this script is materialised from the source
  /// script's data via the pending-transfer flow. Present on reads
  /// for `expecting-transfer` entries.
  required final pulumi.Input<String> transferFrom,

  /// Destination script for a `state: transferred` tombstone. Must
  /// reference a script in the same account; cross-dispatch-namespace
  /// transfers are rejected. Write-only: never present in GET
  /// responses.
  required final pulumi.Input<String> transferredTo,

  /// The kind of export.
  /// Available values: "worker", "durable-object".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cache':
          pulumi.Input.mapInputValue<
            GetWorkerVersionsResultExportsCache,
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
        GetWorkerVersionsResultExportsCache.fromMap,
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
