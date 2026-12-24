// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_mongodb_source_config_exclude_objects_database_collection.dart';

class const StreamSourceConfigMongodbSourceConfigExcludeObjectsDatabase({
  /// Collections in the database.
  /// Structure is documented below.
  final pulumi.Input<
    List<StreamSourceConfigMongodbSourceConfigExcludeObjectsDatabaseCollection>?
  >?
  collections,

  /// Database name.
  final pulumi.Input<String?>? database,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collections':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              StreamSourceConfigMongodbSourceConfigExcludeObjectsDatabaseCollection
            >,
            List<Map<String, dynamic>>
          >(
            collections,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigMongodbSourceConfigExcludeObjectsDatabaseCollection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'database': ?database,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collections: pulumi.decodeOptionalInput(
        map['collections'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamSourceConfigMongodbSourceConfigExcludeObjectsDatabaseCollection
              .fromMap,
        ),
      ),
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
    );
  }
}
