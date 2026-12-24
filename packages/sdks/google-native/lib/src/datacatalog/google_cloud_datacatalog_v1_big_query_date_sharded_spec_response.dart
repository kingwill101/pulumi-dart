// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification for a group of BigQuery tables with the `[prefix]YYYYMMDD` name pattern. For more information, see [Introduction to partitioned tables] (https://cloud.google.com/bigquery/docs/partitioned-tables#partitioning_versus_sharding).
class const GoogleCloudDatacatalogV1BigQueryDateShardedSpecResponse({
  /// The Data Catalog resource name of the dataset entry the current table belongs to. For example: `projects/{PROJECT_ID}/locations/{LOCATION}/entrygroups/{ENTRY_GROUP_ID}/entries/{ENTRY_ID}`.
  required final pulumi.Input<String> dataset,

  /// BigQuery resource name of the latest shard.
  required final pulumi.Input<String> latestShardResource,

  /// Total number of shards.
  required final pulumi.Input<String> shardCount,

  /// The table name prefix of the shards. The name of any given shard is `[table_prefix]YYYYMMDD`. For example, for the `MyTable20180101` shard, the `table_prefix` is `MyTable`.
  required final pulumi.Input<String> tablePrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset': dataset,
      'latestShardResource': latestShardResource,
      'shardCount': shardCount,
      'tablePrefix': tablePrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeInput(map['dataset'], pulumi.decodeString),
      latestShardResource: pulumi.decodeInput(
        map['latestShardResource'],
        pulumi.decodeString,
      ),
      shardCount: pulumi.decodeInput(map['shardCount'], pulumi.decodeString),
      tablePrefix: pulumi.decodeInput(map['tablePrefix'], pulumi.decodeString),
    );
  }
}
