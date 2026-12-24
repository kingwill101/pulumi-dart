// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_oracle_source_config_exclude_objects_oracle_schema_oracle_table.dart';

class const StreamSourceConfigOracleSourceConfigExcludeObjectsOracleSchema({
  /// Tables in the database.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      StreamSourceConfigOracleSourceConfigExcludeObjectsOracleSchemaOracleTable
    >?
  >?
  oracleTables,

  /// Schema name.
  required final pulumi.Input<String> schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oracleTables':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              StreamSourceConfigOracleSourceConfigExcludeObjectsOracleSchemaOracleTable
            >,
            List<Map<String, dynamic>>
          >(
            oracleTables,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigOracleSourceConfigExcludeObjectsOracleSchemaOracleTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schema': schema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oracleTables: pulumi.decodeOptionalInput(
        map['oracleTables'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamSourceConfigOracleSourceConfigExcludeObjectsOracleSchemaOracleTable
              .fromMap,
        ),
      ),
      schema: pulumi.decodeInput(map['schema'], pulumi.decodeString),
    );
  }
}
