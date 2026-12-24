// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_db_shard_key_field_response.dart';

/// Describes a MongoDB shard key
class const MongoDbShardKeySettingResponse({
  /// The fields within the shard key
  required final pulumi.Input<List<MongoDbShardKeyFieldResponse>> fields,

  /// Whether the shard key is unique
  final pulumi.Input<bool?>? isUnique,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fields':
          pulumi.Input.mapInputValue<
            List<MongoDbShardKeyFieldResponse>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  MongoDbShardKeyFieldResponse,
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
        (value) => pulumi.decodeObjectList(
          value,
          MongoDbShardKeyFieldResponse.fromMap,
        ),
      ),
      isUnique: pulumi.decodeOptionalInput(map['isUnique'], pulumi.decodeBool),
    );
  }
}
