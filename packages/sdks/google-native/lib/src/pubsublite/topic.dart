import 'package:pulumi/pulumi.dart' as pulumi;

import 'partition_config_response.dart';
import 'reservation_config_response.dart';
import 'retention_config_response.dart';
import 'topic_args.dart';

/// Creates a new topic.
class Topic extends pulumi.CustomResource {
  late final pulumi.Output<String> location;

  /// The name of the topic. Structured like: projects/{project_number}/locations/{location}/topics/{topic_id}
  late final pulumi.Output<String> name;

  /// The settings for this topic's partitions.
  late final pulumi.Output<PartitionConfigResponse> partitionConfig;
  late final pulumi.Output<String> project;

  /// The settings for this topic's Reservation usage.
  late final pulumi.Output<ReservationConfigResponse> reservationConfig;

  /// The settings for this topic's message retention.
  late final pulumi.Output<RetentionConfigResponse> retentionConfig;

  /// Required. The ID to use for the topic, which will become the final component of the topic's name. This value is structured like: `my-topic-name`.
  late final pulumi.Output<String> topicId;

  /// Creates a new [Topic].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Topic]. {@macro pulumi_pubsublite_v1_topic_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Topic(String name, {TopicArgs? args, pulumi.CustomResourceOptions? options})
    : super(
        'google-native:pubsublite/v1:Topic',
        name,
        pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
        pulumi.CustomResourceOptions(
          version: '0.32.0',
          replaceOnChanges: ['location', 'project', 'topicId'],
        ).merge(options),
      ) {
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    partitionConfig = registerOutput<PartitionConfigResponse>(
      'partitionConfig',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, PartitionConfigResponse.fromMap),
    );
    project = registerOutput<String>('project');
    reservationConfig = registerOutput<ReservationConfigResponse>(
      'reservationConfig',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, ReservationConfigResponse.fromMap),
    );
    retentionConfig = registerOutput<RetentionConfigResponse>(
      'retentionConfig',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, RetentionConfigResponse.fromMap),
    );
    topicId = registerOutput<String>('topicId');
  }

  /// Creates a typed reference to an existing [Topic] resource.
  Topic.reference(String urn)
    : super(
        'google-native:pubsublite/v1:Topic',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    partitionConfig = registerOutput<PartitionConfigResponse>(
      'partitionConfig',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, PartitionConfigResponse.fromMap),
    );
    project = registerOutput<String>('project');
    reservationConfig = registerOutput<ReservationConfigResponse>(
      'reservationConfig',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, ReservationConfigResponse.fromMap),
    );
    retentionConfig = registerOutput<RetentionConfigResponse>(
      'retentionConfig',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, RetentionConfigResponse.fromMap),
    );
    topicId = registerOutput<String>('topicId');
  }
}
