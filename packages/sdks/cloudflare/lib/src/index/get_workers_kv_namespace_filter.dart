// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkersKvNamespaceFilter({
  /// Sort namespaces in ascending (`asc`) or descending (`desc`) order.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Namespace field to sort by (`id` or `title`).
  /// Available values: "id", "title".
  final pulumi.Input<String?>? order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'direction': ?direction, 'order': ?order};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
    );
  }
}
