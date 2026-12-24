// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_config_desired_state.dart';
import 'pub_sub_config.dart';

/// Configuration for a Pub/Sub Lite subscription that writes messages to a destination. User subscriber clients must not connect to this subscription.
class const ExportConfig({
  /// Optional. The name of an optional Pub/Sub Lite topic to publish messages that can not be exported to the destination. For example, the message can not be published to the Pub/Sub service because it does not satisfy the constraints documented at https://cloud.google.com/pubsub/docs/publisher. Structured like: projects/{project_number}/locations/{location}/topics/{topic_id}. Must be within the same project and location as the subscription. The topic may be changed or removed.
  final pulumi.Input<String?>? deadLetterTopic,

  /// The desired state of this export. Setting this to values other than `ACTIVE` and `PAUSED` will result in an error.
  final pulumi.Input<ExportConfigDesiredState?>? desiredState,

  /// Messages are automatically written from the Pub/Sub Lite topic associated with this subscription to a Pub/Sub topic.
  final pulumi.Input<PubSubConfig?>? pubsubConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deadLetterTopic': ?deadLetterTopic,
      'desiredState':
          ?pulumi.Input.mapOptionalInputValue<ExportConfigDesiredState, String>(
            desiredState,
            (value) => value.wireValue,
          ),
      'pubsubConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PubSubConfig,
            Map<String, dynamic>
          >(pubsubConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deadLetterTopic: pulumi.decodeOptionalInput(
        map['deadLetterTopic'],
        pulumi.decodeString,
      ),
      desiredState: pulumi.decodeEnumOptionalInput(
        map['desiredState'],
        ExportConfigDesiredState.fromValue,
      ),
      pubsubConfig: pulumi.decodeOptionalObjectInput(
        map['pubsubConfig'],
        PubSubConfig.fromMap,
      ),
    );
  }
}
