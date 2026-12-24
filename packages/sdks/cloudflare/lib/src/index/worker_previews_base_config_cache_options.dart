// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkerPreviewsBaseConfigCacheOptions({
  /// Whether cached responses are shared across Worker version
  /// uploads. This is independent of `enabled`. It can stay true
  /// while caching is off, so the preference survives turning
  /// caching off and back on.
  final pulumi.Input<bool?>? crossVersionCache,

  /// Whether caching is enabled for this Worker.
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossVersionCache': ?crossVersionCache,
      'enabled': ?enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossVersionCache: pulumi.decodeOptionalInput(
        map['crossVersionCache'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
