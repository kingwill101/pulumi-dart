// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_schema_definition_clustering_key.dart';
import 'table_schema_definition_column.dart';
import 'table_schema_definition_partition_key.dart';
import 'table_schema_definition_static_column.dart';

class const TableSchemaDefinition({
  /// Columns that are part of the clustering key of the table. See `clusteringKey` below.
  final pulumi.Input<List<TableSchemaDefinitionClusteringKey>?>? clusteringKeys,

  /// Regular columns of the table. See `column` below.
  required final pulumi.Input<List<TableSchemaDefinitionColumn>> columns,

  /// Columns that are part of the partition key of the table. See `partitionKey` below.
  required final pulumi.Input<List<TableSchemaDefinitionPartitionKey>>
  partitionKeys,

  /// Columns that have been defined as `STATIC`. Static columns store values that are shared by all rows in the same partition. See `staticColumn` below.
  final pulumi.Input<List<TableSchemaDefinitionStaticColumn>?>? staticColumns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusteringKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<TableSchemaDefinitionClusteringKey>,
            List<Map<String, dynamic>>
          >(
            clusteringKeys,
            (value) =>
                pulumi.Input.encodeList<
                  TableSchemaDefinitionClusteringKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'columns':
          pulumi.Input.mapInputValue<
            List<TableSchemaDefinitionColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  TableSchemaDefinitionColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'partitionKeys':
          pulumi.Input.mapInputValue<
            List<TableSchemaDefinitionPartitionKey>,
            List<Map<String, dynamic>>
          >(
            partitionKeys,
            (value) =>
                pulumi.Input.encodeList<
                  TableSchemaDefinitionPartitionKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'staticColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<TableSchemaDefinitionStaticColumn>,
            List<Map<String, dynamic>>
          >(
            staticColumns,
            (value) =>
                pulumi.Input.encodeList<
                  TableSchemaDefinitionStaticColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusteringKeys: pulumi.decodeOptionalInput(
        map['clusteringKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          TableSchemaDefinitionClusteringKey.fromMap,
        ),
      ),
      columns: pulumi.decodeInput(
        map['columns'],
        (value) =>
            pulumi.decodeObjectList(value, TableSchemaDefinitionColumn.fromMap),
      ),
      partitionKeys: pulumi.decodeInput(
        map['partitionKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          TableSchemaDefinitionPartitionKey.fromMap,
        ),
      ),
      staticColumns: pulumi.decodeOptionalInput(
        map['staticColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          TableSchemaDefinitionStaticColumn.fromMap,
        ),
      ),
    );
  }
}
