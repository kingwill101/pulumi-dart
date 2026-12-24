// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partition_config_response.dart';
import 'reservation_config_response.dart';
import 'retention_config_response.dart';

/// Result data returned by getTopic.
class const GetTopicResult({
  /// The name of the topic. Structured like: projects/{project_number}/locations/{location}/topics/{topic_id}
  final String? name,

  /// The settings for this topic's partitions.
  final PartitionConfigResponse? partitionConfig,

  /// The settings for this topic's Reservation usage.
  final ReservationConfigResponse? reservationConfig,

  /// The settings for this topic's message retention.
  final RetentionConfigResponse? retentionConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'partitionConfig': ?partitionConfig?.toMap(),
      'reservationConfig': ?reservationConfig?.toMap(),
      'retentionConfig': ?retentionConfig?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partitionConfig: pulumi.decodeNullableObject(
        map['partitionConfig'],
        PartitionConfigResponse.fromMap,
      ),
      reservationConfig: pulumi.decodeNullableObject(
        map['reservationConfig'],
        ReservationConfigResponse.fromMap,
      ),
      retentionConfig: pulumi.decodeNullableObject(
        map['retentionConfig'],
        RetentionConfigResponse.fromMap,
      ),
    );
  }
}
