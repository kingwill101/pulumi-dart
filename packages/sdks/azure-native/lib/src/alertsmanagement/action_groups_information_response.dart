// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Action Groups information, used by the alert rule.
class const ActionGroupsInformationResponse({
  /// An optional custom email subject to use in email notifications.
  final pulumi.Input<String?>? customEmailSubject,

  /// An optional custom web-hook payload to use in web-hook notifications.
  final pulumi.Input<String?>? customWebhookPayload,

  /// The Action Group resource IDs.
  required final pulumi.Input<List<String>> groupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customEmailSubject': ?customEmailSubject,
      'customWebhookPayload': ?customWebhookPayload,
      'groupIds': groupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customEmailSubject: pulumi.decodeOptionalInput(
        map['customEmailSubject'],
        pulumi.decodeString,
      ),
      customWebhookPayload: pulumi.decodeOptionalInput(
        map['customWebhookPayload'],
        pulumi.decodeString,
      ),
      groupIds: pulumi.decodeInput(
        map['groupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
