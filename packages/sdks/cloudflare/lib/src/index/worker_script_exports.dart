// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_script_exports_cache.dart';

class const WorkerScriptExports({
  /// Per-entrypoint cache override. When present, this overrides the top-level `cacheOptions` for this specific entrypoint.
  final pulumi.Input<WorkerScriptExportsCache?>? cache,

  /// The kind of entrypoint. A `type: worker` entry overrides the top-level `cacheOptions` for this specific entrypoint.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cache':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerScriptExportsCache,
            Map<String, dynamic>
          >(cache, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cache: pulumi.decodeOptionalObjectInput(
        map['cache'],
        WorkerScriptExportsCache.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
