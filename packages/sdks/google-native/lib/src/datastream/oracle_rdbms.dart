// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_schema.dart';

/// Oracle database structure.
class const OracleRdbms({
  /// Oracle schemas/databases in the database server.
  final pulumi.Input<List<OracleSchema>?>? oracleSchemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oracleSchemas':
          ?pulumi.Input.mapOptionalInputValue<
            List<OracleSchema>,
            List<Map<String, dynamic>>
          >(
            oracleSchemas,
            (value) =>
                pulumi.Input.encodeList<OracleSchema, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oracleSchemas: pulumi.decodeOptionalInput(
        map['oracleSchemas'],
        (value) => pulumi.decodeObjectList(value, OracleSchema.fromMap),
      ),
    );
  }
}
