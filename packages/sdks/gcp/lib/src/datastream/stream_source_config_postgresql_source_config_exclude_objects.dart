// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_postgresql_source_config_exclude_objects_postgresql_schema.dart';

class const StreamSourceConfigPostgresqlSourceConfigExcludeObjects({
  /// PostgreSQL schemas on the server
  /// Structure is documented below.
  required final pulumi.Input<
    List<StreamSourceConfigPostgresqlSourceConfigExcludeObjectsPostgresqlSchema>
  >
  postgresqlSchemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postgresqlSchemas':
          pulumi.Input.mapInputValue<
            List<
              StreamSourceConfigPostgresqlSourceConfigExcludeObjectsPostgresqlSchema
            >,
            List<Map<String, dynamic>>
          >(
            postgresqlSchemas,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigPostgresqlSourceConfigExcludeObjectsPostgresqlSchema,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      postgresqlSchemas: pulumi.decodeInput(
        map['postgresqlSchemas'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamSourceConfigPostgresqlSourceConfigExcludeObjectsPostgresqlSchema
              .fromMap,
        ),
      ),
    );
  }
}
