// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of KeySchema
class const KeySchemaResponse({
  /// The name of a key attribute.
  final pulumi.Input<String?>? attributeName,

  /// The role that this key attribute will assume:  +   ``HASH`` - partition key  +   ``RANGE`` - sort key    The partition key of an item is also known as its *hash attribute*. The term 'hash attribute' derives from DynamoDB's usage of an internal hash function to evenly distribute data items across partitions, based on their partition key values. The sort key of an item is also known as its *range attribute*. The term 'range attribute' derives from the way DynamoDB stores items with the same partition key physically close together, in sorted order by the sort key value.
  final pulumi.Input<String?>? keyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeName': ?attributeName,
      'keyType': ?keyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeName: pulumi.decodeOptionalInput(
        map['attributeName'],
        pulumi.decodeString,
      ),
      keyType: pulumi.decodeOptionalInput(map['keyType'], pulumi.decodeString),
    );
  }
}
