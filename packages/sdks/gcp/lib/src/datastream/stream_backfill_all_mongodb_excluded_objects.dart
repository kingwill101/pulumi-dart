// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_backfill_all_mongodb_excluded_objects_database.dart';

class const StreamBackfillAllMongodbExcludedObjects({
  /// MongoDB databases in the cluster.
  /// Structure is documented below.
  required final pulumi.Input<
    List<StreamBackfillAllMongodbExcludedObjectsDatabase>
  >
  databases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databases':
          pulumi.Input.mapInputValue<
            List<StreamBackfillAllMongodbExcludedObjectsDatabase>,
            List<Map<String, dynamic>>
          >(
            databases,
            (value) =>
                pulumi.Input.encodeList<
                  StreamBackfillAllMongodbExcludedObjectsDatabase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databases: pulumi.decodeInput(
        map['databases'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamBackfillAllMongodbExcludedObjectsDatabase.fromMap,
        ),
      ),
    );
  }
}
