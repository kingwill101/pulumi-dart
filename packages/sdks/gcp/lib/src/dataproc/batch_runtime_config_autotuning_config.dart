// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BatchRuntimeConfigAutotuningConfig({
  /// Optional. Scenarios for which tunings are applied.
  /// Each value may be one of: `AUTO`, `SCALING`, `BROADCAST_HASH_JOIN`, `MEMORY`.
  final pulumi.Input<List<String>?>? scenarios,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scenarios': ?scenarios};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scenarios: pulumi.decodeOptionalInput(
        map['scenarios'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
