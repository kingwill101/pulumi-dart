// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduleTargetEcsParametersPlacementStrategy({
  /// The field to apply the placement strategy against.
  final pulumi.Input<String?>? field,

  /// The type of placement strategy. One of: `random`, `spread`, `binpack`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'field': ?field, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeOptionalInput(map['field'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
