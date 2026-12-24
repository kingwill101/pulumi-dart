// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getStreamWebhook.
class const GetStreamWebhookResult({
  /// The account identifier tag.
  final String? accountId,

  /// The date and time the webhook was last modified.
  final String? modified,

  /// The URL where webhooks will be sent.
  final String? notificationUrl,

  /// The secret used to verify webhook signatures.
  final String? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'modified': ?modified,
      'notificationUrl': ?notificationUrl,
      'secret': ?secret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      modified: pulumi.decodeOptional(map['modified'], pulumi.decodeString),
      notificationUrl: pulumi.decodeOptional(
        map['notificationUrl'],
        pulumi.decodeString,
      ),
      secret: pulumi.decodeOptional(map['secret'], pulumi.decodeString),
    );
  }
}
