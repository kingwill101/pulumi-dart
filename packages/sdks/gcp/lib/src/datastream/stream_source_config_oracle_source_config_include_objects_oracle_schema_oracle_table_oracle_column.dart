// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamSourceConfigOracleSourceConfigIncludeObjectsOracleSchemaOracleTableOracleColumn({
  /// Column name.
  final pulumi.Input<String?>? column,

  /// The Oracle data type. Full data types list can be found here:
  /// https://docs.oracle.com/en/database/oracle/oracle-database/21/sqlrf/Data-Types.html
  final pulumi.Input<String?>? dataType,

  /// (Output)
  /// Column encoding.
  final pulumi.Input<String?>? encoding,

  /// (Output)
  /// Column length.
  final pulumi.Input<int?>? length,

  /// (Output)
  /// Whether or not the column can accept a null value.
  final pulumi.Input<bool?>? nullable,

  /// (Output)
  /// The ordinal position of the column in the table.
  final pulumi.Input<int?>? ordinalPosition,

  /// (Output)
  /// Column precision.
  final pulumi.Input<int?>? precision,

  /// (Output)
  /// Whether or not the column represents a primary key.
  final pulumi.Input<bool?>? primaryKey,

  /// (Output)
  /// Column scale.
  final pulumi.Input<int?>? scale,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'column': ?column,
      'dataType': ?dataType,
      'encoding': ?encoding,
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
      column: pulumi.decodeOptionalInput(map['column'], pulumi.decodeString),
      dataType: pulumi.decodeOptionalInput(
        map['dataType'],
        pulumi.decodeString,
      ),
      encoding: pulumi.decodeOptionalInput(
        map['encoding'],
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
