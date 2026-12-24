// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSecretsStoreFilter({
  /// Direction to sort objects.
  /// Available values: "asc", "desc".
  required final pulumi.Input<String> direction,

  /// Order stores by values in the given field.
  /// Available values: "name", "created", "modified".
  required final pulumi.Input<String> order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'direction': direction, 'order': order};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeString),
    );
  }
}
