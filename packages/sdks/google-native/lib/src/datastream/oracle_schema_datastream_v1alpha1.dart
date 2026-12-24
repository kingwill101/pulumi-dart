// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_table_datastream_v1alpha1.dart';

/// Oracle schema.
class const OracleSchemaDatastreamV1alpha1({
  /// Tables in the schema.
  final pulumi.Input<List<OracleTableDatastreamV1alpha1>?>? oracleTables,

  /// Schema name.
  final pulumi.Input<String?>? schemaName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oracleTables':
          ?pulumi.Input.mapOptionalInputValue<
            List<OracleTableDatastreamV1alpha1>,
            List<Map<String, dynamic>>
          >(
            oracleTables,
            (value) =>
                pulumi.Input.encodeList<
                  OracleTableDatastreamV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schemaName': ?schemaName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oracleTables: pulumi.decodeOptionalInput(
        map['oracleTables'],
        (value) => pulumi.decodeObjectList(
          value,
          OracleTableDatastreamV1alpha1.fromMap,
        ),
      ),
      schemaName: pulumi.decodeOptionalInput(
        map['schemaName'],
        pulumi.decodeString,
      ),
    );
  }
}
