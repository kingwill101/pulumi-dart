// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_partition_properties_response.dart';

/// Result data returned by listEnergyServicePartitions.
class const ListEnergyServicePartitionsResult({
  /// List of data partitions along with their properties in a given OEP resource.
  final List<DataPartitionPropertiesResponse>? dataPartitionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPartitionInfo': ?switch (dataPartitionInfo) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DataPartitionPropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPartitionInfo: pulumi.decodeOptional(
        map['dataPartitionInfo'],
        (value) => pulumi.decodeObjectList(
          value,
          DataPartitionPropertiesResponse.fromMap,
        ),
      ),
    );
  }
}
