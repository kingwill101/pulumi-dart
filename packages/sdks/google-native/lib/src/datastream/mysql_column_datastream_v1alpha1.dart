// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MySQL Column.
class const MysqlColumnDatastreamV1alpha1({
  /// Column collation.
  final pulumi.Input<String?>? collation,

  /// Column name.
  final pulumi.Input<String?>? columnName,

  /// The MySQL data type. Full data types list can be found here: https://dev.mysql.com/doc/refman/8.0/en/data-types.html
  final pulumi.Input<String?>? dataType,

  /// Column length.
  final pulumi.Input<int?>? length,

  /// Whether or not the column can accept a null value.
  final pulumi.Input<bool?>? nullable,

  /// The ordinal position of the column in the table.
  final pulumi.Input<int?>? ordinalPosition,

  /// Whether or not the column represents a primary key.
  final pulumi.Input<bool?>? primaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collation': ?collation,
      'columnName': ?columnName,
      'dataType': ?dataType,
      'length': ?length,
      'nullable': ?nullable,
      'ordinalPosition': ?ordinalPosition,
      'primaryKey': ?primaryKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collation: pulumi.decodeOptionalInput(
        map['collation'],
        pulumi.decodeString,
      ),
      columnName: pulumi.decodeOptionalInput(
        map['columnName'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeOptionalInput(
        map['dataType'],
        pulumi.decodeString,
      ),
      length: pulumi.decodeOptionalInput(map['length'], pulumi.decodeInt),
      nullable: pulumi.decodeOptionalInput(map['nullable'], pulumi.decodeBool),
      ordinalPosition: pulumi.decodeOptionalInput(
        map['ordinalPosition'],
        pulumi.decodeInt,
      ),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeBool,
      ),
    );
  }
}
