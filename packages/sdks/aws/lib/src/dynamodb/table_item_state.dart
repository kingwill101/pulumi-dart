// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TableItem resources.
class const TableItemState({
  /// Hash key to use for lookups and identification of the item
  final pulumi.Input<String?>? hashKey,

  /// Canonical string representation of the hash key value. Binary values are base64-encoded; numbers and strings are taken verbatim.
  final pulumi.Input<String?>? hashKeyValue,

  /// JSON representation of a map of attribute name/value pairs, one for each attribute. Only the primary key attributes are required; you can optionally provide other attribute name-value pairs for the item.
  final pulumi.Input<String?>? item,

  /// Range key to use for lookups and identification of the item. Required if there is range key defined in the table.
  final pulumi.Input<String?>? rangeKey,

  /// Canonical string representation of the range key value, when the table has a range key. Same encoding as `hashKeyValue`.
  final pulumi.Input<String?>? rangeKeyValue,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name or ARN of the table to contain the item.
  ///
  /// &gt; **Note:** Names included in `item` are represented internally with everything but letters removed. There is the possibility of collisions if two names, once filtered, are the same. For example, the names `your-name-here` and `yournamehere` will overlap and cause an error.
  final pulumi.Input<String?>? tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hashKey': ?hashKey,
      'hashKeyValue': ?hashKeyValue,
      'item': ?item,
      'rangeKey': ?rangeKey,
      'rangeKeyValue': ?rangeKeyValue,
      'region': ?region,
      'tableName': ?tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hashKey: pulumi.decodeOptionalInput(map['hashKey'], pulumi.decodeString),
      hashKeyValue: pulumi.decodeOptionalInput(
        map['hashKeyValue'],
        pulumi.decodeString,
      ),
      item: pulumi.decodeOptionalInput(map['item'], pulumi.decodeString),
      rangeKey: pulumi.decodeOptionalInput(
        map['rangeKey'],
        pulumi.decodeString,
      ),
      rangeKeyValue: pulumi.decodeOptionalInput(
        map['rangeKeyValue'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
    );
  }
}
