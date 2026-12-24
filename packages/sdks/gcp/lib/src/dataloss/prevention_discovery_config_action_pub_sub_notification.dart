// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_action_pub_sub_notification_pubsub_condition.dart';

class const PreventionDiscoveryConfigActionPubSubNotification({
  /// How much data to include in the pub/sub message.
  /// Possible values are: `TABLE_PROFILE`, `RESOURCE_NAME`, `FILE_STORE_PROFILE`.
  final pulumi.Input<String?>? detailOfMessage,

  /// The type of event that triggers a Pub/Sub. At most one PubSubNotification per EventType is permitted.
  /// Possible values are: `NEW_PROFILE`, `CHANGED_PROFILE`, `SCORE_INCREASED`, `ERROR_CHANGED`.
  final pulumi.Input<String?>? event,

  /// Conditions for triggering pubsub
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDiscoveryConfigActionPubSubNotificationPubsubCondition?
  >?
  pubsubCondition,

  /// Cloud Pub/Sub topic to send notifications to. Format is projects/{project}/topics/{topic}.
  final pulumi.Input<String?>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detailOfMessage': ?detailOfMessage,
      'event': ?event,
      'pubsubCondition':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigActionPubSubNotificationPubsubCondition,
            Map<String, dynamic>
          >(pubsubCondition, (value) => value.toMap()),
      'topic': ?topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detailOfMessage: pulumi.decodeOptionalInput(
        map['detailOfMessage'],
        pulumi.decodeString,
      ),
      event: pulumi.decodeOptionalInput(map['event'], pulumi.decodeString),
      pubsubCondition: pulumi.decodeOptionalObjectInput(
        map['pubsubCondition'],
        PreventionDiscoveryConfigActionPubSubNotificationPubsubCondition
            .fromMap,
      ),
      topic: pulumi.decodeOptionalInput(map['topic'], pulumi.decodeString),
    );
  }
}
