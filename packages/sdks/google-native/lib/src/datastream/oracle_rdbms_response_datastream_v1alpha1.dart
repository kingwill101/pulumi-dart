// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_schema_response_datastream_v1alpha1.dart';

/// Oracle database structure.
class const OracleRdbmsResponseDatastreamV1alpha1({
  /// Oracle schemas/databases in the database server.
  required final pulumi.Input<List<OracleSchemaResponseDatastreamV1alpha1>>
  oracleSchemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oracleSchemas':
          pulumi.Input.mapInputValue<
            List<OracleSchemaResponseDatastreamV1alpha1>,
            List<Map<String, dynamic>>
          >(
            oracleSchemas,
            (value) =>
                pulumi.Input.encodeList<
                  OracleSchemaResponseDatastreamV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oracleSchemas: pulumi.decodeInput(
        map['oracleSchemas'],
        (value) => pulumi.decodeObjectList(
          value,
          OracleSchemaResponseDatastreamV1alpha1.fromMap,
        ),
      ),
    );
  }
}
