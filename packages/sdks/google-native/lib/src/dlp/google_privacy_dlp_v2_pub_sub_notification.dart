// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_data_profile_pub_sub_condition.dart';
import 'google_privacy_dlp_v2_pub_sub_notification_detail_of_message.dart';
import 'google_privacy_dlp_v2_pub_sub_notification_event.dart';

/// Send a Pub/Sub message into the given Pub/Sub topic to connect other systems to data profile generation. The message payload data will be the byte serialization of `DataProfilePubSubMessage`.
class const GooglePrivacyDlpV2PubSubNotification({
  /// How much data to include in the Pub/Sub message. If the user wishes to limit the size of the message, they can use resource_name and fetch the profile fields they wish to. Per table profile (not per column).
  final pulumi.Input<GooglePrivacyDlpV2PubSubNotificationDetailOfMessage?>?
  detailOfMessage,

  /// The type of event that triggers a Pub/Sub. At most one `PubSubNotification` per EventType is permitted.
  final pulumi.Input<GooglePrivacyDlpV2PubSubNotificationEvent?>? event,

  /// Conditions (e.g., data risk or sensitivity level) for triggering a Pub/Sub.
  final pulumi.Input<GooglePrivacyDlpV2DataProfilePubSubCondition?>?
  pubsubCondition,

  /// Cloud Pub/Sub topic to send notifications to. Format is projects/{project}/topics/{topic}.
  final pulumi.Input<String?>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detailOfMessage':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2PubSubNotificationDetailOfMessage,
            String
          >(detailOfMessage, (value) => value.wireValue),
      'event':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2PubSubNotificationEvent,
            String
          >(event, (value) => value.wireValue),
      'pubsubCondition':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2DataProfilePubSubCondition,
            Map<String, dynamic>
          >(pubsubCondition, (value) => value.toMap()),
      'topic': ?topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detailOfMessage: pulumi.decodeEnumOptionalInput(
        map['detailOfMessage'],
        GooglePrivacyDlpV2PubSubNotificationDetailOfMessage.fromValue,
      ),
      event: pulumi.decodeEnumOptionalInput(
        map['event'],
        GooglePrivacyDlpV2PubSubNotificationEvent.fromValue,
      ),
      pubsubCondition: pulumi.decodeOptionalObjectInput(
        map['pubsubCondition'],
        GooglePrivacyDlpV2DataProfilePubSubCondition.fromMap,
      ),
      topic: pulumi.decodeOptionalInput(map['topic'], pulumi.decodeString),
    );
  }
}
