// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Oracle Column.
class const OracleColumnResponseDatastreamV1alpha1({
  /// Column name.
  required final pulumi.Input<String> columnName,

  /// The Oracle data type.
  required final pulumi.Input<String> dataType,

  /// Column encoding.
  required final pulumi.Input<String> encoding,

  /// Column length.
  required final pulumi.Input<int> length,

  /// Whether or not the column can accept a null value.
  required final pulumi.Input<bool> nullable,

  /// The ordinal position of the column in the table.
  required final pulumi.Input<int> ordinalPosition,

  /// Column precision.
  required final pulumi.Input<int> precision,

  /// Whether or not the column represents a primary key.
  required final pulumi.Input<bool> primaryKey,

  /// Column scale.
  required final pulumi.Input<int> scale,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnName': columnName,
      'dataType': dataType,
      'encoding': encoding,
      'length': length,
      'nullable': nullable,
      'ordinalPosition': ordinalPosition,
      'precision': precision,
      'primaryKey': primaryKey,
      'scale': scale,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
      dataType: pulumi.decodeInput(map['dataType'], pulumi.decodeString),
      encoding: pulumi.decodeInput(map['encoding'], pulumi.decodeString),
      length: pulumi.decodeInput(map['length'], pulumi.decodeInt),
      nullable: pulumi.decodeInput(map['nullable'], pulumi.decodeBool),
      ordinalPosition: pulumi.decodeInput(
        map['ordinalPosition'],
        pulumi.decodeInt,
      ),
      precision: pulumi.decodeInput(map['precision'], pulumi.decodeInt),
      primaryKey: pulumi.decodeInput(map['primaryKey'], pulumi.decodeBool),
      scale: pulumi.decodeInput(map['scale'], pulumi.decodeInt),
    );
  }
}
