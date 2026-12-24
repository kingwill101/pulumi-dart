// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lite_topic_partition_config.dart';
import 'lite_topic_reservation_config.dart';
import 'lite_topic_retention_config.dart';

/// {@template pulumi_pubsub_lite_topic_lite_topic_args_doc}
/// The set of arguments for LiteTopic.
/// {@endtemplate}
/// {@macro pulumi_pubsub_lite_topic_lite_topic_args_doc}
class const LiteTopicArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Name of the topic.
  final pulumi.Input<String?>? name,

  /// The settings for this topic's partitions.
  /// Structure is documented below.
  final pulumi.Input<LiteTopicPartitionConfig?>? partitionConfig,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The region of the pubsub lite topic.
  final pulumi.Input<String?>? region,

  /// The settings for this topic's Reservation usage.
  /// Structure is documented below.
  final pulumi.Input<LiteTopicReservationConfig?>? reservationConfig,

  /// The settings for a topic's message retention.
  /// Structure is documented below.
  final pulumi.Input<LiteTopicRetentionConfig?>? retentionConfig,

  /// The zone of the pubsub lite topic.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'name': ?name,
      'partitionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LiteTopicPartitionConfig,
            Map<String, dynamic>
          >(partitionConfig, (value) => value.toMap()),
      'project': ?project,
      'region': ?region,
      'reservationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LiteTopicReservationConfig,
            Map<String, dynamic>
          >(reservationConfig, (value) => value.toMap()),
      'retentionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LiteTopicRetentionConfig,
            Map<String, dynamic>
          >(retentionConfig, (value) => value.toMap()),
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partitionConfig: pulumi.decodeOptionalObjectInput(
        map['partitionConfig'],
        LiteTopicPartitionConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      reservationConfig: pulumi.decodeOptionalObjectInput(
        map['reservationConfig'],
        LiteTopicReservationConfig.fromMap,
      ),
      retentionConfig: pulumi.decodeOptionalObjectInput(
        map['retentionConfig'],
        LiteTopicRetentionConfig.fromMap,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
