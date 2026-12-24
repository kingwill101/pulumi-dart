// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTaskExecutionPlacementStrategy({
  /// Field to apply the placement strategy against.
  final pulumi.Input<String?>? field,

  /// Type of placement strategy. Valid values are `random`, `spread`, and `binpack`.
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
