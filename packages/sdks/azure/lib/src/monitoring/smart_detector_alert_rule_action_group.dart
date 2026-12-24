// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SmartDetectorAlertRuleActionGroup({
  /// Specifies a custom email subject if Email Receiver is specified in Monitor Action Group resource.
  final pulumi.Input<String?>? emailSubject,

  /// Specifies the action group ids.
  required final pulumi.Input<List<String>> ids,

  /// A JSON String which Specifies the custom webhook payload if Webhook Receiver is specified in Monitor Action Group resource.
  final pulumi.Input<String?>? webhookPayload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailSubject': ?emailSubject,
      'ids': ids,
      'webhookPayload': ?webhookPayload,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailSubject: pulumi.decodeOptionalInput(
        map['emailSubject'],
        pulumi.decodeString,
      ),
      ids: pulumi.decodeInput(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      webhookPayload: pulumi.decodeOptionalInput(
        map['webhookPayload'],
        pulumi.decodeString,
      ),
    );
  }
}
