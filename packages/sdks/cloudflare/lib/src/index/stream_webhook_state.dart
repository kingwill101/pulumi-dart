// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering StreamWebhook resources.
class const StreamWebhookState({
  /// The account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// The date and time the webhook was last modified.
  final pulumi.Input<String?>? modified,

  /// The URL where webhooks will be sent.
  final pulumi.Input<String?>? notificationUrl,

  /// The secret used to verify webhook signatures.
  final pulumi.Input<String?>? secret,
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
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      modified: pulumi.decodeOptionalInput(
        map['modified'],
        pulumi.decodeString,
      ),
      notificationUrl: pulumi.decodeOptionalInput(
        map['notificationUrl'],
        pulumi.decodeString,
      ),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
    );
  }
}
