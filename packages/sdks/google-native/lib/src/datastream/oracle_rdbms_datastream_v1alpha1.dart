// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_schema_datastream_v1alpha1.dart';

/// Oracle database structure.
class const OracleRdbmsDatastreamV1alpha1({
  /// Oracle schemas/databases in the database server.
  final pulumi.Input<List<OracleSchemaDatastreamV1alpha1>?>? oracleSchemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oracleSchemas':
          ?pulumi.Input.mapOptionalInputValue<
            List<OracleSchemaDatastreamV1alpha1>,
            List<Map<String, dynamic>>
          >(
            oracleSchemas,
            (value) =>
                pulumi.Input.encodeList<
                  OracleSchemaDatastreamV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oracleSchemas: pulumi.decodeOptionalInput(
        map['oracleSchemas'],
        (value) => pulumi.decodeObjectList(
          value,
          OracleSchemaDatastreamV1alpha1.fromMap,
        ),
      ),
    );
  }
}
