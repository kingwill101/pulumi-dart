// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_response.dart';

/// The settings for a topic's partitions.
class const PartitionConfigResponse({
  /// The capacity configuration.
  required final pulumi.Input<CapacityResponse> capacity,

  /// The number of partitions in the topic. Must be at least 1. Once a topic has been created the number of partitions can be increased but not decreased. Message ordering is not guaranteed across a topic resize. For more information see https://cloud.google.com/pubsub/lite/docs/topics#scaling_capacity
  required final pulumi.Input<String> count,

  /// DEPRECATED: Use capacity instead which can express a superset of configurations. Every partition in the topic is allocated throughput equivalent to `scale` times the standard partition throughput (4 MiB/s). This is also reflected in the cost of this topic; a topic with `scale` of 2 and count of 10 is charged for 20 partitions. This value must be in the range [1,4].
  required final pulumi.Input<int> scale,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity':
          pulumi.Input.mapInputValue<CapacityResponse, Map<String, dynamic>>(
            capacity,
            (value) => value.toMap(),
          ),
      'count': count,
      'scale': scale,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeObjectInput(
        map['capacity'],
        CapacityResponse.fromMap,
      ),
      count: pulumi.decodeInput(map['count'], pulumi.decodeString),
      scale: pulumi.decodeInput(map['scale'], pulumi.decodeInt),
    );
  }
}
