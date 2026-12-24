// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustListsResultItem({
  required final pulumi.Input<String> createdAt,

  /// Provide the list item description (optional).
  required final pulumi.Input<String> description,

  /// Specify the item value.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'description': description,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
