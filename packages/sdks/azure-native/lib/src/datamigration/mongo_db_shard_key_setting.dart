// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_db_shard_key_field.dart';

/// Describes a MongoDB shard key
class const MongoDbShardKeySetting({
  /// The fields within the shard key
  required final pulumi.Input<List<MongoDbShardKeyField>> fields,

  /// Whether the shard key is unique
  final pulumi.Input<bool?>? isUnique,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          pulumi.Input.mapInputValue<
            List<MongoDbShardKeyField>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  MongoDbShardKeyField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isUnique': ?isUnique,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(value, MongoDbShardKeyField.fromMap),
      ),
      isUnique: pulumi.decodeOptionalInput(map['isUnique'], pulumi.decodeBool),
    );
  }
}
