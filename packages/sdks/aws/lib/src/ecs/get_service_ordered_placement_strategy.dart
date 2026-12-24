// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceOrderedPlacementStrategy({
  /// Field to apply placement strategy against
  required final pulumi.Input<String> field,

  /// Constraint type
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'field': field, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
