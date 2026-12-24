// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_export.dart';
import 'google_privacy_dlp_v2_pub_sub_notification.dart';

/// A task to execute when a data profile has been generated.
class const GooglePrivacyDlpV2DataProfileAction({
  /// Export data profiles into a provided location.
  final pulumi.Input<GooglePrivacyDlpV2Export?>? exportData,

  /// Publish a message into the Pub/Sub topic.
  final pulumi.Input<GooglePrivacyDlpV2PubSubNotification?>? pubSubNotification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportData':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2Export,
            Map<String, dynamic>
          >(exportData, (value) => value.toMap()),
      'pubSubNotification':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2PubSubNotification,
            Map<String, dynamic>
          >(pubSubNotification, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportData: pulumi.decodeOptionalObjectInput(
        map['exportData'],
        GooglePrivacyDlpV2Export.fromMap,
      ),
      pubSubNotification: pulumi.decodeOptionalObjectInput(
        map['pubSubNotification'],
        GooglePrivacyDlpV2PubSubNotification.fromMap,
      ),
    );
  }
}
