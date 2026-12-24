// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_mongodb_source_config_include_objects_database_collection.dart';

class const StreamSourceConfigMongodbSourceConfigIncludeObjectsDatabase({
  /// Collections in the database.
  /// Structure is documented below.
  final pulumi.Input<
    List<StreamSourceConfigMongodbSourceConfigIncludeObjectsDatabaseCollection>?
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
              StreamSourceConfigMongodbSourceConfigIncludeObjectsDatabaseCollection
            >,
            List<Map<String, dynamic>>
          >(
            collections,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigMongodbSourceConfigIncludeObjectsDatabaseCollection,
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
          StreamSourceConfigMongodbSourceConfigIncludeObjectsDatabaseCollection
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
