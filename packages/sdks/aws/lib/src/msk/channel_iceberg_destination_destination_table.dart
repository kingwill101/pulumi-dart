// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_iceberg_destination_destination_table_partition_spec.dart';

class const ChannelIcebergDestinationDestinationTable({
  /// Name of the destination namespace (database) in the AWS Glue Data Catalog.
  final pulumi.Input<String?>? destinationDatabaseName,

  /// Name of the destination Apache Iceberg table.
  final pulumi.Input<String?>? destinationTableName,

  /// Partition specification for the destination table. See `partitionSpec` Block below.
  final pulumi.Input<ChannelIcebergDestinationDestinationTablePartitionSpec?>?
  partitionSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationDatabaseName': ?destinationDatabaseName,
      'destinationTableName': ?destinationTableName,
      'partitionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelIcebergDestinationDestinationTablePartitionSpec,
            Map<String, dynamic>
          >(partitionSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationDatabaseName: pulumi.decodeOptionalInput(
        map['destinationDatabaseName'],
        pulumi.decodeString,
      ),
      destinationTableName: pulumi.decodeOptionalInput(
        map['destinationTableName'],
        pulumi.decodeString,
      ),
      partitionSpec: pulumi.decodeOptionalObjectInput(
        map['partitionSpec'],
        ChannelIcebergDestinationDestinationTablePartitionSpec.fromMap,
      ),
    );
  }
}
