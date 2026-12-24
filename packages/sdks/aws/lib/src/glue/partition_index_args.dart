// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partition_index_partition_index.dart';

/// {@template pulumi_glue_partition_index_partition_index_args_doc}
/// The set of arguments for PartitionIndex.
/// {@endtemplate}
/// {@macro pulumi_glue_partition_index_partition_index_args_doc}
class const PartitionIndexArgs({
  /// Catalog ID where the table resides.
  final pulumi.Input<String?>? catalogId,

  /// Name of the metadata database where the table metadata resides. For Hive compatibility, this must be all lowercase.
  required final pulumi.Input<String> databaseName,

  /// Configuration block for a partition index. See `partitionIndex` Block below.
  required final pulumi.Input<PartitionIndexPartitionIndex> partitionIndex,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the table. For Hive compatibility, this must be entirely lowercase.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'databaseName': databaseName,
      'partitionIndex':
          pulumi.Input.mapInputValue<
            PartitionIndexPartitionIndex,
            Map<String, dynamic>
          >(partitionIndex, (value) => value.toMap()),
      'region': ?region,
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      partitionIndex: pulumi.decodeObjectInput(
        map['partitionIndex'],
        PartitionIndexPartitionIndex.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
