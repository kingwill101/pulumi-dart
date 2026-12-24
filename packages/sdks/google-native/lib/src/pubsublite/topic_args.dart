// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partition_config.dart';
import 'reservation_config.dart';
import 'retention_config.dart';

/// {@template pulumi_pubsublite_v1_topic_args_doc}
/// The set of arguments for Topic.
/// {@endtemplate}
/// {@macro pulumi_pubsublite_v1_topic_args_doc}
class const TopicArgs({
  final pulumi.Input<String?>? location,

  /// The name of the topic. Structured like: projects/{project_number}/locations/{location}/topics/{topic_id}
  final pulumi.Input<String?>? name,

  /// The settings for this topic's partitions.
  final pulumi.Input<PartitionConfig?>? partitionConfig,
  final pulumi.Input<String?>? project,

  /// The settings for this topic's Reservation usage.
  final pulumi.Input<ReservationConfig?>? reservationConfig,

  /// The settings for this topic's message retention.
  final pulumi.Input<RetentionConfig?>? retentionConfig,

  /// Required. The ID to use for the topic, which will become the final component of the topic's name. This value is structured like: `my-topic-name`.
  required final pulumi.Input<String> topicId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'name': ?name,
      'partitionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PartitionConfig,
            Map<String, dynamic>
          >(partitionConfig, (value) => value.toMap()),
      'project': ?project,
      'reservationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ReservationConfig,
            Map<String, dynamic>
          >(reservationConfig, (value) => value.toMap()),
      'retentionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RetentionConfig,
            Map<String, dynamic>
          >(retentionConfig, (value) => value.toMap()),
      'topicId': topicId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partitionConfig: pulumi.decodeOptionalObjectInput(
        map['partitionConfig'],
        PartitionConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      reservationConfig: pulumi.decodeOptionalObjectInput(
        map['reservationConfig'],
        ReservationConfig.fromMap,
      ),
      retentionConfig: pulumi.decodeOptionalObjectInput(
        map['retentionConfig'],
        RetentionConfig.fromMap,
      ),
      topicId: pulumi.decodeInput(map['topicId'], pulumi.decodeString),
    );
  }
}
