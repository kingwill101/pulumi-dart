// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduledQueryRulesAlertAction({
  /// List of action group reference resource IDs.
  required final pulumi.Input<List<String>> actionGroups,

  /// Custom payload to be sent for all webhook payloads in alerting action.
  final pulumi.Input<String?>? customWebhookPayload,

  /// Custom subject override for all email ids in Azure action group.
  final pulumi.Input<String?>? emailSubject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroups': actionGroups,
      'customWebhookPayload': ?customWebhookPayload,
      'emailSubject': ?emailSubject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroups: pulumi.decodeInput(
        map['actionGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customWebhookPayload: pulumi.decodeOptionalInput(
        map['customWebhookPayload'],
        pulumi.decodeString,
      ),
      emailSubject: pulumi.decodeOptionalInput(
        map['emailSubject'],
        pulumi.decodeString,
      ),
    );
  }
}
