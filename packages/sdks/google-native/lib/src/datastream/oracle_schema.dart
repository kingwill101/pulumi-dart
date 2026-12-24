// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_table.dart';

/// Oracle schema.
class const OracleSchema({
  /// Tables in the schema.
  final pulumi.Input<List<OracleTable>?>? oracleTables,

  /// Schema name.
  final pulumi.Input<String?>? schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oracleTables':
          ?pulumi.Input.mapOptionalInputValue<
            List<OracleTable>,
            List<Map<String, dynamic>>
          >(
            oracleTables,
            (value) =>
                pulumi.Input.encodeList<OracleTable, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'schema': ?schema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oracleTables: pulumi.decodeOptionalInput(
        map['oracleTables'],
        (value) => pulumi.decodeObjectList(value, OracleTable.fromMap),
      ),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
    );
  }
}
