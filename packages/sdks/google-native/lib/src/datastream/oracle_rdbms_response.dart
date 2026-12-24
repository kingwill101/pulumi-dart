// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_schema_response.dart';

/// Oracle database structure.
class const OracleRdbmsResponse({
  /// Oracle schemas/databases in the database server.
  required final pulumi.Input<List<OracleSchemaResponse>> oracleSchemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oracleSchemas':
          pulumi.Input.mapInputValue<
            List<OracleSchemaResponse>,
            List<Map<String, dynamic>>
          >(
            oracleSchemas,
            (value) =>
                pulumi.Input.encodeList<
                  OracleSchemaResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oracleSchemas: pulumi.decodeInput(
        map['oracleSchemas'],
        (value) => pulumi.decodeObjectList(value, OracleSchemaResponse.fromMap),
      ),
    );
  }
}
