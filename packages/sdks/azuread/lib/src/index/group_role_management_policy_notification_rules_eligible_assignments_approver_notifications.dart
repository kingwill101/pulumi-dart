// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsApproverNotifications({
  /// The additional recipients to notify
  final pulumi.Input<List<String>?>? additionalRecipients,

  /// Whether the default recipients are notified
  required final pulumi.Input<bool> defaultRecipients,

  /// What level of notifications are sent
  required final pulumi.Input<String> notificationLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalRecipients': ?additionalRecipients,
      'defaultRecipients': defaultRecipients,
      'notificationLevel': notificationLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalRecipients: pulumi.decodeOptionalInput(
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
