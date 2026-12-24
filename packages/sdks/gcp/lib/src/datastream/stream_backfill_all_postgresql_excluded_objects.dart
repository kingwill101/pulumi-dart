// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_backfill_all_postgresql_excluded_objects_postgresql_schema.dart';

class const StreamBackfillAllPostgresqlExcludedObjects({
  /// PostgreSQL schemas on the server
  /// Structure is documented below.
  required final pulumi.Input<
    List<StreamBackfillAllPostgresqlExcludedObjectsPostgresqlSchema>
  >
  postgresqlSchemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'postgresqlSchemas':
          pulumi.Input.mapInputValue<
            List<StreamBackfillAllPostgresqlExcludedObjectsPostgresqlSchema>,
            List<Map<String, dynamic>>
          >(
            postgresqlSchemas,
            (value) =>
                pulumi.Input.encodeList<
                  StreamBackfillAllPostgresqlExcludedObjectsPostgresqlSchema,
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
          StreamBackfillAllPostgresqlExcludedObjectsPostgresqlSchema.fromMap,
        ),
      ),
    );
  }
}
