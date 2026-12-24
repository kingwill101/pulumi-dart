// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableGlobalSecondaryIndexKeySchema({
  /// Name of the attribute; must be defined as an attribute in the resource.
  required final pulumi.Input<String> attributeName,

  /// The type of key. Valid values are `HASH` (partition key) or `RANGE` (sort key). You can specify up to 4 attributes with `keyType = "HASH"` and up to 4 attributes with `keyType = "RANGE"`.
  required final pulumi.Input<String> keyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeName': attributeName,
      'keyType': keyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeName: pulumi.decodeInput(
        map['attributeName'],
        pulumi.decodeString,
      ),
      keyType: pulumi.decodeInput(map['keyType'], pulumi.decodeString),
    );
  }
}
