// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MySQL Column.
class const MysqlColumn({
  /// Column collation.
  final pulumi.Input<String?>? collation,

  /// Column name.
  final pulumi.Input<String?>? column,

  /// The MySQL data type. Full data types list can be found here: https://dev.mysql.com/doc/refman/8.0/en/data-types.html
  final pulumi.Input<String?>? dataType,

  /// Column length.
  final pulumi.Input<int?>? length,

  /// Whether or not the column can accept a null value.
  final pulumi.Input<bool?>? nullable,

  /// The ordinal position of the column in the table.
  final pulumi.Input<int?>? ordinalPosition,

  /// Column precision.
  final pulumi.Input<int?>? precision,

  /// Whether or not the column represents a primary key.
  final pulumi.Input<bool?>? primaryKey,

  /// Column scale.
  final pulumi.Input<int?>? scale,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collation': ?collation,
      'column': ?column,
      'dataType': ?dataType,
      'length': ?length,
      'nullable': ?nullable,
      'ordinalPosition': ?ordinalPosition,
      'precision': ?precision,
      'primaryKey': ?primaryKey,
      'scale': ?scale,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collation: pulumi.decodeOptionalInput(
        map['collation'],
        pulumi.decodeString,
      ),
      column: pulumi.decodeOptionalInput(map['column'], pulumi.decodeString),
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
      precision: pulumi.decodeOptionalInput(map['precision'], pulumi.decodeInt),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeBool,
      ),
      scale: pulumi.decodeOptionalInput(map['scale'], pulumi.decodeInt),
    );
  }
}
