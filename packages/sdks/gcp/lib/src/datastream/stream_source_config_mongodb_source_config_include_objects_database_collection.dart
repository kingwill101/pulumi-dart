// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_mongodb_source_config_include_objects_database_collection_field.dart';

class const StreamSourceConfigMongodbSourceConfigIncludeObjectsDatabaseCollection({
  /// Collection name.
  final pulumi.Input<String?>? collection,

  /// Fields in the collection.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      StreamSourceConfigMongodbSourceConfigIncludeObjectsDatabaseCollectionField
    >?
  >?
  fields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collection': ?collection,
      'fields':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              StreamSourceConfigMongodbSourceConfigIncludeObjectsDatabaseCollectionField
            >,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigMongodbSourceConfigIncludeObjectsDatabaseCollectionField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collection: pulumi.decodeOptionalInput(
        map['collection'],
        pulumi.decodeString,
      ),
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamSourceConfigMongodbSourceConfigIncludeObjectsDatabaseCollectionField
              .fromMap,
        ),
      ),
    );
  }
}
