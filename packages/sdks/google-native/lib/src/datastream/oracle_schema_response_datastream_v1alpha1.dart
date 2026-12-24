// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_table_response_datastream_v1alpha1.dart';

/// Oracle schema.
class const OracleSchemaResponseDatastreamV1alpha1({
  /// Tables in the schema.
  required final pulumi.Input<List<OracleTableResponseDatastreamV1alpha1>>
  oracleTables,

  /// Schema name.
  required final pulumi.Input<String> schemaName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oracleTables':
          pulumi.Input.mapInputValue<
            List<OracleTableResponseDatastreamV1alpha1>,
            List<Map<String, dynamic>>
          >(
            oracleTables,
            (value) =>
                pulumi.Input.encodeList<
                  OracleTableResponseDatastreamV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schemaName': schemaName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oracleTables: pulumi.decodeInput(
        map['oracleTables'],
        (value) => pulumi.decodeObjectList(
          value,
          OracleTableResponseDatastreamV1alpha1.fromMap,
        ),
      ),
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
    );
  }
}
