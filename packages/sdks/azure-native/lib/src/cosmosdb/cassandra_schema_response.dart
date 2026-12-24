// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cassandra_partition_key_response.dart';
import 'cluster_key_response.dart';
import 'column_response.dart';

/// Cosmos DB Cassandra table schema
class const CassandraSchemaResponse({
  /// List of cluster key.
  final pulumi.Input<List<ClusterKeyResponse>?>? clusterKeys,

  /// List of Cassandra table columns.
  final pulumi.Input<List<ColumnResponse>?>? columns,

  /// List of partition key.
  final pulumi.Input<List<CassandraPartitionKeyResponse>?>? partitionKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterKeyResponse>,
            List<Map<String, dynamic>>
          >(
            clusterKeys,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterKeyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<ColumnResponse>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<ColumnResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'partitionKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<CassandraPartitionKeyResponse>,
            List<Map<String, dynamic>>
          >(
            partitionKeys,
            (value) =>
                pulumi.Input.encodeList<
                  CassandraPartitionKeyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterKeys: pulumi.decodeOptionalInput(
        map['clusterKeys'],
        (value) => pulumi.decodeObjectList(value, ClusterKeyResponse.fromMap),
      ),
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(value, ColumnResponse.fromMap),
      ),
      partitionKeys: pulumi.decodeOptionalInput(
        map['partitionKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          CassandraPartitionKeyResponse.fromMap,
        ),
      ),
    );
  }
}
