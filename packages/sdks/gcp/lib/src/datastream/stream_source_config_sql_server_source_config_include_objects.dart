// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_sql_server_source_config_include_objects_schema.dart';

class const StreamSourceConfigSqlServerSourceConfigIncludeObjects({
  /// Spanner schemas in the database
  /// Structure is documented below.
  required final pulumi.Input<
    List<StreamSourceConfigSqlServerSourceConfigIncludeObjectsSchema>
  >
  schemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schemas':
          pulumi.Input.mapInputValue<
            List<StreamSourceConfigSqlServerSourceConfigIncludeObjectsSchema>,
            List<Map<String, dynamic>>
          >(
            schemas,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigSqlServerSourceConfigIncludeObjectsSchema,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schemas: pulumi.decodeInput(
        map['schemas'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamSourceConfigSqlServerSourceConfigIncludeObjectsSchema.fromMap,
        ),
      ),
    );
  }
}
