// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRoleManagementPolicyNotificationRuleEligibleActivationApproverNotification({
  /// A list of additional email addresses that will receive these notifications.
  required final pulumi.Input<List<String>> additionalRecipients,

  /// (Boolean) Should the default recipients receive these notifications.
  required final pulumi.Input<bool> defaultRecipients,

  /// (String) What level of notifications should be sent. Either `All` or `Critical`.
  required final pulumi.Input<String> notificationLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalRecipients': additionalRecipients,
      'defaultRecipients': defaultRecipients,
      'notificationLevel': notificationLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalRecipients: pulumi.decodeInput(
        map['additionalRecipients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultRecipients: pulumi.decodeInput(
        map['defaultRecipients'],
        pulumi.decodeBool,
      ),
      notificationLevel: pulumi.decodeInput(
        map['notificationLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
