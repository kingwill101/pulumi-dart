// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dynamodb_get_table_item_get_table_item_args_doc}
/// Arguments for getTableItem.
/// {@endtemplate}
/// {@macro pulumi_dynamodb_get_table_item_get_table_item_args_doc}
class const GetTableItemArgs({
  /// One or more substitution tokens for attribute names in an expression. Use the `#` character in an expression to dereference an attribute name.
  final pulumi.Input<Map<String, String>?>? expressionAttributeNames,

  /// Map of attribute names to AttributeValue objects, representing the primary key of the item to retrieve. For the primary key, you must provide all of the attributes. For example, with a simple primary key, you only need to provide a value for the partition key. For a composite primary key, you must provide values for both the partition key and the sort key.
  required final pulumi.Input<String> key,

  /// String that identifies one or more attributes to retrieve from the table. These attributes can include scalars, sets, or elements of a JSON document. The attributes in the expression must be separated by commas.
  final pulumi.Input<String?>? projectionExpression,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name or ARN of the table containing the requested item.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressionAttributeNames': ?expressionAttributeNames,
      'key': key,
      'projectionExpression': ?projectionExpression,
      'region': ?region,
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressionAttributeNames: pulumi.decodeOptionalInput(
        map['expressionAttributeNames'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      projectionExpression: pulumi.decodeOptionalInput(
        map['projectionExpression'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
