// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_table_response.dart';

/// Oracle schema.
class const OracleSchemaResponse({
  /// Tables in the schema.
  required final pulumi.Input<List<OracleTableResponse>> oracleTables,

  /// Schema name.
  required final pulumi.Input<String> schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oracleTables':
          pulumi.Input.mapInputValue<
            List<OracleTableResponse>,
            List<Map<String, dynamic>>
          >(
            oracleTables,
            (value) =>
                pulumi.Input.encodeList<
                  OracleTableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schema': schema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oracleTables: pulumi.decodeInput(
        map['oracleTables'],
        (value) => pulumi.decodeObjectList(value, OracleTableResponse.fromMap),
      ),
      schema: pulumi.decodeInput(map['schema'], pulumi.decodeString),
    );
  }
}
