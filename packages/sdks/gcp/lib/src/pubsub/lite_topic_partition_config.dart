// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lite_topic_partition_config_capacity.dart';

class const LiteTopicPartitionConfig({
  /// The capacity configuration.
  /// Structure is documented below.
  final pulumi.Input<LiteTopicPartitionConfigCapacity?>? capacity,

  /// The number of partitions in the topic. Must be at least 1.
  required final pulumi.Input<int> count,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity':
          ?pulumi.Input.mapOptionalInputValue<
            LiteTopicPartitionConfigCapacity,
            Map<String, dynamic>
          >(capacity, (value) => value.toMap()),
      'count': count,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalObjectInput(
        map['capacity'],
        LiteTopicPartitionConfigCapacity.fromMap,
      ),
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
    );
  }
}
