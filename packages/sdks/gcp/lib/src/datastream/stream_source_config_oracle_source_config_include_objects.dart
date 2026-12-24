// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_oracle_source_config_include_objects_oracle_schema.dart';

class const StreamSourceConfigOracleSourceConfigIncludeObjects({
  /// Oracle schemas/databases in the database server
  /// Structure is documented below.
  required final pulumi.Input<
    List<StreamSourceConfigOracleSourceConfigIncludeObjectsOracleSchema>
  >
  oracleSchemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oracleSchemas':
          pulumi.Input.mapInputValue<
            List<
              StreamSourceConfigOracleSourceConfigIncludeObjectsOracleSchema
            >,
            List<Map<String, dynamic>>
          >(
            oracleSchemas,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigOracleSourceConfigIncludeObjectsOracleSchema,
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
          StreamSourceConfigOracleSourceConfigIncludeObjectsOracleSchema
              .fromMap,
        ),
      ),
    );
  }
}
