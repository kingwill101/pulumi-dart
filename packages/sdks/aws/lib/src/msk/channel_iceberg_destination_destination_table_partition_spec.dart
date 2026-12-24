// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_iceberg_destination_destination_table_partition_spec_source.dart';

class const ChannelIcebergDestinationDestinationTablePartitionSpec({
  /// Partitioning strategy applied to records written to the table. `TIME_HOUR` partitions by hour using a timestamp source column.
  required final pulumi.Input<String> partitionStrategy,

  /// Source column used by the partitioning strategy. For `TIME_HOUR`, exactly one source must be specified and its column must be a timestamp. See `source` Block below.
  final pulumi.Input<
    List<ChannelIcebergDestinationDestinationTablePartitionSpecSource>?
  >?
  sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'partitionStrategy': partitionStrategy,
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<ChannelIcebergDestinationDestinationTablePartitionSpecSource>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelIcebergDestinationDestinationTablePartitionSpecSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partitionStrategy: pulumi.decodeInput(
        map['partitionStrategy'],
        pulumi.decodeString,
      ),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelIcebergDestinationDestinationTablePartitionSpecSource.fromMap,
        ),
      ),
    );
  }
}
