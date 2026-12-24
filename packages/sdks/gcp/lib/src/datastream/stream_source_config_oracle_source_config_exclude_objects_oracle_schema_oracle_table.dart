// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_oracle_source_config_exclude_objects_oracle_schema_oracle_table_oracle_column.dart';

class const StreamSourceConfigOracleSourceConfigExcludeObjectsOracleSchemaOracleTable({
  /// Oracle columns in the schema. When unspecified as part of include/exclude objects, includes/excludes everything.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      StreamSourceConfigOracleSourceConfigExcludeObjectsOracleSchemaOracleTableOracleColumn
    >?
  >?
  oracleColumns,

  /// Table name.
  required final pulumi.Input<String> table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oracleColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              StreamSourceConfigOracleSourceConfigExcludeObjectsOracleSchemaOracleTableOracleColumn
            >,
            List<Map<String, dynamic>>
          >(
            oracleColumns,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigOracleSourceConfigExcludeObjectsOracleSchemaOracleTableOracleColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'table': table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oracleColumns: pulumi.decodeOptionalInput(
        map['oracleColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamSourceConfigOracleSourceConfigExcludeObjectsOracleSchemaOracleTableOracleColumn
              .fromMap,
        ),
      ),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
    );
  }
}
