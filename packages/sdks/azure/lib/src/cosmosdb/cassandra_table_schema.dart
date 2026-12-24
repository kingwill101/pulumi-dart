// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cassandra_table_schema_cluster_key.dart';
import 'cassandra_table_schema_column.dart';
import 'cassandra_table_schema_partition_key.dart';

class const CassandraTableSchema({
  /// One or more `clusterKey` blocks as defined below.
  final pulumi.Input<List<CassandraTableSchemaClusterKey>?>? clusterKeys,

  /// One or more `column` blocks as defined below.
  required final pulumi.Input<List<CassandraTableSchemaColumn>> columns,

  /// One or more `partitionKey` blocks as defined below.
  required final pulumi.Input<List<CassandraTableSchemaPartitionKey>>
  partitionKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<CassandraTableSchemaClusterKey>,
            List<Map<String, dynamic>>
          >(
            clusterKeys,
            (value) =>
                pulumi.Input.encodeList<
                  CassandraTableSchemaClusterKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'columns':
          pulumi.Input.mapInputValue<
            List<CassandraTableSchemaColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  CassandraTableSchemaColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'partitionKeys':
          pulumi.Input.mapInputValue<
            List<CassandraTableSchemaPartitionKey>,
            List<Map<String, dynamic>>
          >(
            partitionKeys,
            (value) =>
                pulumi.Input.encodeList<
                  CassandraTableSchemaPartitionKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterKeys: pulumi.decodeOptionalInput(
        map['clusterKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          CassandraTableSchemaClusterKey.fromMap,
        ),
      ),
      columns: pulumi.decodeInput(
        map['columns'],
        (value) =>
            pulumi.decodeObjectList(value, CassandraTableSchemaColumn.fromMap),
      ),
      partitionKeys: pulumi.decodeInput(
        map['partitionKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          CassandraTableSchemaPartitionKey.fromMap,
        ),
      ),
    );
  }
}
