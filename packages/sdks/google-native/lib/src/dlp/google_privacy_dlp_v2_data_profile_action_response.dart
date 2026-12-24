// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_export_response.dart';
import 'google_privacy_dlp_v2_pub_sub_notification_response.dart';

/// A task to execute when a data profile has been generated.
class const GooglePrivacyDlpV2DataProfileActionResponse({
  /// Export data profiles into a provided location.
  required final pulumi.Input<GooglePrivacyDlpV2ExportResponse> exportData,

  /// Publish a message into the Pub/Sub topic.
  required final pulumi.Input<GooglePrivacyDlpV2PubSubNotificationResponse>
  pubSubNotification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportData':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2ExportResponse,
            Map<String, dynamic>
          >(exportData, (value) => value.toMap()),
      'pubSubNotification':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2PubSubNotificationResponse,
            Map<String, dynamic>
          >(pubSubNotification, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportData: pulumi.decodeObjectInput(
        map['exportData'],
        GooglePrivacyDlpV2ExportResponse.fromMap,
      ),
      pubSubNotification: pulumi.decodeObjectInput(
        map['pubSubNotification'],
        GooglePrivacyDlpV2PubSubNotificationResponse.fromMap,
      ),
    );
  }
}
