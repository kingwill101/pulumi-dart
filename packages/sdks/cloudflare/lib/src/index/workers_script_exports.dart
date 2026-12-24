// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workers_script_exports_cache.dart';

class const WorkersScriptExports({
  /// Per-entrypoint cache override. When present, this overrides the top-level `cacheOptions` for this specific entrypoint.
  final pulumi.Input<WorkersScriptExportsCache?>? cache,

  /// The kind of entrypoint. A `type: worker` entry overrides the top-level `cacheOptions` for this specific entrypoint.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cache':
          ?pulumi.Input.mapOptionalInputValue<
            WorkersScriptExportsCache,
            Map<String, dynamic>
          >(cache, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cache: pulumi.decodeOptionalObjectInput(
        map['cache'],
        WorkersScriptExportsCache.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
