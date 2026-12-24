// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partition_index_partition_index.dart';

/// Input properties used for looking up and filtering PartitionIndex resources.
class const PartitionIndexState({
  /// Catalog ID where the table resides.
  final pulumi.Input<String?>? catalogId,

  /// Name of the metadata database where the table metadata resides. For Hive compatibility, this must be all lowercase.
  final pulumi.Input<String?>? databaseName,

  /// Configuration block for a partition index. See `partitionIndex` Block below.
  final pulumi.Input<PartitionIndexPartitionIndex?>? partitionIndex,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the table. For Hive compatibility, this must be entirely lowercase.
  final pulumi.Input<String?>? tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'databaseName': ?databaseName,
      'partitionIndex':
          ?pulumi.Input.mapOptionalInputValue<
            PartitionIndexPartitionIndex,
            Map<String, dynamic>
          >(partitionIndex, (value) => value.toMap()),
      'region': ?region,
      'tableName': ?tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      partitionIndex: pulumi.decodeOptionalObjectInput(
        map['partitionIndex'],
        PartitionIndexPartitionIndex.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
    );
  }
}
