// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GlobalSecondaryIndexKeySchema({
  /// Name of the attribute.
  required final pulumi.Input<String> attributeName,

  /// Type of the attribute in the index.
  /// Valid values are `S` (string), `N` (number), or `B` (binary).
  required final pulumi.Input<String> attributeType,

  /// Key type.
  /// Valid values are `HASH` or `RANGE`.
  required final pulumi.Input<String> keyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeName': attributeName,
      'attributeType': attributeType,
      'keyType': keyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeName: pulumi.decodeInput(
        map['attributeName'],
        pulumi.decodeString,
      ),
      attributeType: pulumi.decodeInput(
        map['attributeType'],
        pulumi.decodeString,
      ),
      keyType: pulumi.decodeInput(map['keyType'], pulumi.decodeString),
    );
  }
}
