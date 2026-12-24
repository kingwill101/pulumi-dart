// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_backfill_all_spanner_excluded_objects_schema.dart';

class const StreamBackfillAllSpannerExcludedObjects({
  /// Spanner schemas in the database
  /// Structure is documented below.
  required final pulumi.Input<
    List<StreamBackfillAllSpannerExcludedObjectsSchema>
  >
  schemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schemas':
          pulumi.Input.mapInputValue<
            List<StreamBackfillAllSpannerExcludedObjectsSchema>,
            List<Map<String, dynamic>>
          >(
            schemas,
            (value) =>
                pulumi.Input.encodeList<
                  StreamBackfillAllSpannerExcludedObjectsSchema,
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
          StreamBackfillAllSpannerExcludedObjectsSchema.fromMap,
        ),
      ),
    );
  }
}
