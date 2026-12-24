// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_column.dart';

/// Oracle table.
class const OracleTable({
  /// Oracle columns in the schema. When unspecified as part of include/exclude objects, includes/excludes everything.
  final pulumi.Input<List<OracleColumn>?>? oracleColumns,

  /// Table name.
  final pulumi.Input<String?>? table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oracleColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<OracleColumn>,
            List<Map<String, dynamic>>
          >(
            oracleColumns,
            (value) =>
                pulumi.Input.encodeList<OracleColumn, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'table': ?table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oracleColumns: pulumi.decodeOptionalInput(
        map['oracleColumns'],
        (value) => pulumi.decodeObjectList(value, OracleColumn.fromMap),
      ),
      table: pulumi.decodeOptionalInput(map['table'], pulumi.decodeString),
    );
  }
}
