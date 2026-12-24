// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a column to sort
class const OrderBy({
  /// Describes the actual column name to sort by
  final pulumi.Input<String?>? field,

  /// Describes if results should be in ascending/descending order
  final pulumi.Input<dynamic>? order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'field': ?field, 'order': ?order};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeOptionalInput(map['field'], pulumi.decodeString),
      order: pulumi.decodeOptionalInput(map['order'], (value) => value),
    );
  }
}
