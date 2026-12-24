// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_data_profile_pub_sub_condition_response.dart';

/// Send a Pub/Sub message into the given Pub/Sub topic to connect other systems to data profile generation. The message payload data will be the byte serialization of `DataProfilePubSubMessage`.
class const GooglePrivacyDlpV2PubSubNotificationResponse({
  /// How much data to include in the Pub/Sub message. If the user wishes to limit the size of the message, they can use resource_name and fetch the profile fields they wish to. Per table profile (not per column).
  required final pulumi.Input<String> detailOfMessage,

  /// The type of event that triggers a Pub/Sub. At most one `PubSubNotification` per EventType is permitted.
  required final pulumi.Input<String> event,

  /// Conditions (e.g., data risk or sensitivity level) for triggering a Pub/Sub.
  required final pulumi.Input<
    GooglePrivacyDlpV2DataProfilePubSubConditionResponse
  >
  pubsubCondition,

  /// Cloud Pub/Sub topic to send notifications to. Format is projects/{project}/topics/{topic}.
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detailOfMessage': detailOfMessage,
      'event': event,
      'pubsubCondition':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DataProfilePubSubConditionResponse,
            Map<String, dynamic>
          >(pubsubCondition, (value) => value.toMap()),
      'topic': topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detailOfMessage: pulumi.decodeInput(
        map['detailOfMessage'],
        pulumi.decodeString,
      ),
      event: pulumi.decodeInput(map['event'], pulumi.decodeString),
      pubsubCondition: pulumi.decodeObjectInput(
        map['pubsubCondition'],
        GooglePrivacyDlpV2DataProfilePubSubConditionResponse.fromMap,
      ),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
    );
  }
}
