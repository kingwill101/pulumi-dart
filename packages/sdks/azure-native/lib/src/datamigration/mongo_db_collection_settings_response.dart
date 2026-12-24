// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_db_shard_key_setting_response.dart';

/// Describes how an individual MongoDB collection should be migrated
class const MongoDbCollectionSettingsResponse({
  /// Whether the migrator is allowed to drop the target collection in the course of performing a migration. The default is true.
  final pulumi.Input<bool?>? canDelete,

  /// Describes a MongoDB shard key
  final pulumi.Input<MongoDbShardKeySettingResponse?>? shardKey,

  /// The RUs that should be configured on a CosmosDB target, or null to use the default. This has no effect on non-CosmosDB targets.
  final pulumi.Input<int?>? targetRUs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canDelete': ?canDelete,
      'shardKey':
          ?pulumi.Input.mapOptionalInputValue<
            MongoDbShardKeySettingResponse,
            Map<String, dynamic>
          >(shardKey, (value) => value.toMap()),
      'targetRUs': ?targetRUs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canDelete: pulumi.decodeOptionalInput(
        map['canDelete'],
        pulumi.decodeBool,
      ),
      shardKey: pulumi.decodeOptionalObjectInput(
        map['shardKey'],
        MongoDbShardKeySettingResponse.fromMap,
      ),
      targetRUs: pulumi.decodeOptionalInput(map['targetRUs'], pulumi.decodeInt),
    );
  }
}
