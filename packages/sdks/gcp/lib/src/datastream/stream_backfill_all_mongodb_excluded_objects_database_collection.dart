// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_backfill_all_mongodb_excluded_objects_database_collection_field.dart';

class const StreamBackfillAllMongodbExcludedObjectsDatabaseCollection({
  /// Collection name.
  required final pulumi.Input<String> collection,

  /// Fields in the collection.
  /// Structure is documented below.
  final pulumi.Input<
    List<StreamBackfillAllMongodbExcludedObjectsDatabaseCollectionField>?
  >?
  fields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collection': collection,
      'fields':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              StreamBackfillAllMongodbExcludedObjectsDatabaseCollectionField
            >,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  StreamBackfillAllMongodbExcludedObjectsDatabaseCollectionField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collection: pulumi.decodeInput(map['collection'], pulumi.decodeString),
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamBackfillAllMongodbExcludedObjectsDatabaseCollectionField
              .fromMap,
        ),
      ),
    );
  }
}
