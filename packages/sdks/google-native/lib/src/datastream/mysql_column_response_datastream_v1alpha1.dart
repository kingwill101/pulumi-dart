// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MySQL Column.
class const MysqlColumnResponseDatastreamV1alpha1({
  /// Column collation.
  required final pulumi.Input<String> collation,

  /// Column name.
  required final pulumi.Input<String> columnName,

  /// The MySQL data type. Full data types list can be found here: https://dev.mysql.com/doc/refman/8.0/en/data-types.html
  required final pulumi.Input<String> dataType,

  /// Column length.
  required final pulumi.Input<int> length,

  /// Whether or not the column can accept a null value.
  required final pulumi.Input<bool> nullable,

  /// The ordinal position of the column in the table.
  required final pulumi.Input<int> ordinalPosition,

  /// Whether or not the column represents a primary key.
  required final pulumi.Input<bool> primaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collation': collation,
      'columnName': columnName,
      'dataType': dataType,
      'length': length,
      'nullable': nullable,
      'ordinalPosition': ordinalPosition,
      'primaryKey': primaryKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collation: pulumi.decodeInput(map['collation'], pulumi.decodeString),
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
      dataType: pulumi.decodeInput(map['dataType'], pulumi.decodeString),
      length: pulumi.decodeInput(map['length'], pulumi.decodeInt),
      nullable: pulumi.decodeInput(map['nullable'], pulumi.decodeBool),
      ordinalPosition: pulumi.decodeInput(
        map['ordinalPosition'],
        pulumi.decodeInt,
      ),
      primaryKey: pulumi.decodeInput(map['primaryKey'], pulumi.decodeBool),
    );
  }
}
