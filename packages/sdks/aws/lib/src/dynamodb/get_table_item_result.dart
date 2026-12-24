// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTableItem.
class const GetTableItemResult({
  final Map<String, String>? expressionAttributeNames,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// JSON representation of a map of attribute names to [AttributeValue](https://docs.aws.amazon.com/amazondynamodb/latest/APIReference/API_AttributeValue.html) objects, as specified by ProjectionExpression.
  final String? item,
  final String? key,
  final String? projectionExpression,
  final String? region,
  final String? tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressionAttributeNames': ?expressionAttributeNames,
      'id': ?id,
      'item': ?item,
      'key': ?key,
      'projectionExpression': ?projectionExpression,
      'region': ?region,
      'tableName': ?tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressionAttributeNames: pulumi.decodeOptional(
        map['expressionAttributeNames'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      item: pulumi.decodeOptional(map['item'], pulumi.decodeString),
      key: pulumi.decodeOptional(map['key'], pulumi.decodeString),
      projectionExpression: pulumi.decodeOptional(
        map['projectionExpression'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tableName: pulumi.decodeOptional(map['tableName'], pulumi.decodeString),
    );
  }
}
