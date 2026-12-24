// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cassandra_partition_key.dart';
import 'cluster_key.dart';
import 'column.dart';

/// Cosmos DB Cassandra table schema
class const CassandraSchema({
  /// List of cluster key.
  final pulumi.Input<List<ClusterKey>?>? clusterKeys,

  /// List of Cassandra table columns.
  final pulumi.Input<List<Column>?>? columns,

  /// List of partition key.
  final pulumi.Input<List<CassandraPartitionKey>?>? partitionKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterKey>,
            List<Map<String, dynamic>>
          >(
            clusterKeys,
            (value) =>
                pulumi.Input.encodeList<ClusterKey, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<Column>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) => pulumi.Input.encodeList<Column, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'partitionKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<CassandraPartitionKey>,
            List<Map<String, dynamic>>
          >(
            partitionKeys,
            (value) =>
                pulumi.Input.encodeList<
                  CassandraPartitionKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterKeys: pulumi.decodeOptionalInput(
        map['clusterKeys'],
        (value) => pulumi.decodeObjectList(value, ClusterKey.fromMap),
      ),
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(value, Column.fromMap),
      ),
      partitionKeys: pulumi.decodeOptionalInput(
        map['partitionKeys'],
        (value) =>
            pulumi.decodeObjectList(value, CassandraPartitionKey.fromMap),
      ),
    );
  }
}
