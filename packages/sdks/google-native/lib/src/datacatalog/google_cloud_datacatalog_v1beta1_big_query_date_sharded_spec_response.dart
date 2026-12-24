// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Spec for a group of BigQuery tables with name pattern `[prefix]YYYYMMDD`. Context: https://cloud.google.com/bigquery/docs/partitioned-tables#partitioning_versus_sharding
class const GoogleCloudDatacatalogV1beta1BigQueryDateShardedSpecResponse({
  /// The Data Catalog resource name of the dataset entry the current table belongs to, for example, `projects/{project_id}/locations/{location}/entrygroups/{entry_group_id}/entries/{entry_id}`.
  required final pulumi.Input<String> dataset,

  /// Total number of shards.
  required final pulumi.Input<String> shardCount,

  /// The table name prefix of the shards. The name of any given shard is `[table_prefix]YYYYMMDD`, for example, for shard `MyTable20180101`, the `table_prefix` is `MyTable`.
  required final pulumi.Input<String> tablePrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset': dataset,
      'shardCount': shardCount,
      'tablePrefix': tablePrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeInput(map['dataset'], pulumi.decodeString),
      shardCount: pulumi.decodeInput(map['shardCount'], pulumi.decodeString),
      tablePrefix: pulumi.decodeInput(map['tablePrefix'], pulumi.decodeString),
    );
  }
}
