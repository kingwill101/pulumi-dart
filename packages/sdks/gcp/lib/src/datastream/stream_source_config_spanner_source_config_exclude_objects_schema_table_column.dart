// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamSourceConfigSpannerSourceConfigExcludeObjectsSchemaTableColumn({
  /// Column name.
  final pulumi.Input<String?>? column,

  /// (Output)
  /// The Spanner data type. Full data types list can be found here:
  /// https://docs.cloud.google.com/spanner/docs/reference/standard-sql/data-types
  final pulumi.Input<String?>? dataType,

  /// (Output)
  /// Whether the column is a primary key.
  final pulumi.Input<bool?>? isPrimaryKey,

  /// (Output)
  /// The ordinal position of the column in the table.
  final pulumi.Input<int?>? ordinalPosition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'column': ?column,
      'dataType': ?dataType,
      'isPrimaryKey': ?isPrimaryKey,
      'ordinalPosition': ?ordinalPosition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      column: pulumi.decodeOptionalInput(map['column'], pulumi.decodeString),
      dataType: pulumi.decodeOptionalInput(
        map['dataType'],
        pulumi.decodeString,
      ),
      isPrimaryKey: pulumi.decodeOptionalInput(
        map['isPrimaryKey'],
        pulumi.decodeBool,
      ),
      ordinalPosition: pulumi.decodeOptionalInput(
        map['ordinalPosition'],
        pulumi.decodeInt,
      ),
    );
  }
}
