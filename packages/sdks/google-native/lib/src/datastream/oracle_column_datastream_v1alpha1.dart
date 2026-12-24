// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Oracle Column.
class const OracleColumnDatastreamV1alpha1({
  /// Column name.
  final pulumi.Input<String?>? columnName,

  /// The Oracle data type.
  final pulumi.Input<String?>? dataType,

  /// Column encoding.
  final pulumi.Input<String?>? encoding,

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
      'columnName': ?columnName,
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
      columnName: pulumi.decodeOptionalInput(
        map['columnName'],
        pulumi.decodeString,
      ),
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
