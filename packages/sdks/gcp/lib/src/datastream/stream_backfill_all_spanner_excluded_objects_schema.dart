// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_backfill_all_spanner_excluded_objects_schema_table.dart';

class const StreamBackfillAllSpannerExcludedObjectsSchema({
  /// Schema name.
  required final pulumi.Input<String> schema,

  /// Tables in the schema.
  /// Structure is documented below.
  final pulumi.Input<List<StreamBackfillAllSpannerExcludedObjectsSchemaTable>?>?
  tables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schema': schema,
      'tables':
          ?pulumi.Input.mapOptionalInputValue<
            List<StreamBackfillAllSpannerExcludedObjectsSchemaTable>,
            List<Map<String, dynamic>>
          >(
            tables,
            (value) =>
                pulumi.Input.encodeList<
                  StreamBackfillAllSpannerExcludedObjectsSchemaTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schema: pulumi.decodeInput(map['schema'], pulumi.decodeString),
      tables: pulumi.decodeOptionalInput(
        map['tables'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamBackfillAllSpannerExcludedObjectsSchemaTable.fromMap,
        ),
      ),
    );
  }
}
