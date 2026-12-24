// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_backfill_all_mongodb_excluded_objects_database_collection.dart';

class const StreamBackfillAllMongodbExcludedObjectsDatabase({
  /// Collections in the database.
  /// Structure is documented below.
  final pulumi.Input<
    List<StreamBackfillAllMongodbExcludedObjectsDatabaseCollection>?
  >?
  collections,

  /// Database name.
  required final pulumi.Input<String> database,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collections':
          ?pulumi.Input.mapOptionalInputValue<
            List<StreamBackfillAllMongodbExcludedObjectsDatabaseCollection>,
            List<Map<String, dynamic>>
          >(
            collections,
            (value) =>
                pulumi.Input.encodeList<
                  StreamBackfillAllMongodbExcludedObjectsDatabaseCollection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'database': database,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collections: pulumi.decodeOptionalInput(
        map['collections'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamBackfillAllMongodbExcludedObjectsDatabaseCollection.fromMap,
        ),
      ),
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
    );
  }
}
