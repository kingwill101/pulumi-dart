// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_backfill_all_sql_server_excluded_objects_schema.dart';

class const StreamBackfillAllSqlServerExcludedObjects({
  /// SQL Server schemas/databases in the database server
  /// Structure is documented below.
  required final pulumi.Input<
    List<StreamBackfillAllSqlServerExcludedObjectsSchema>
  >
  schemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schemas':
          pulumi.Input.mapInputValue<
            List<StreamBackfillAllSqlServerExcludedObjectsSchema>,
            List<Map<String, dynamic>>
          >(
            schemas,
            (value) =>
                pulumi.Input.encodeList<
                  StreamBackfillAllSqlServerExcludedObjectsSchema,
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
          StreamBackfillAllSqlServerExcludedObjectsSchema.fromMap,
        ),
      ),
    );
  }
}
