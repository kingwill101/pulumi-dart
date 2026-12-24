// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_management_policy_rule_target.dart';

/// The role management policy notification rule.
class const RoleManagementPolicyNotificationRule({
  /// The id of the rule.
  final pulumi.Input<String?>? id,

  /// Determines if the notification will be sent to the recipient type specified in the policy rule.
  final pulumi.Input<bool?>? isDefaultRecipientsEnabled,

  /// The notification level.
  final pulumi.Input<dynamic>? notificationLevel,

  /// The list of notification recipients.
  final pulumi.Input<List<String>?>? notificationRecipients,

  /// The type of notification.
  final pulumi.Input<dynamic>? notificationType,

  /// The recipient type.
  final pulumi.Input<dynamic>? recipientType,

  /// The type of rule
  /// Expected value is 'RoleManagementPolicyNotificationRule'.
  required final pulumi.Input<String> ruleType,

  /// The target of the current rule.
  final pulumi.Input<RoleManagementPolicyRuleTarget?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'isDefaultRecipientsEnabled': ?isDefaultRecipientsEnabled,
      'notificationLevel': ?notificationLevel,
      'notificationRecipients': ?notificationRecipients,
      'notificationType': ?notificationType,
      'recipientType': ?recipientType,
      'ruleType': ruleType,
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyRuleTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isDefaultRecipientsEnabled: pulumi.decodeOptionalInput(
        map['isDefaultRecipientsEnabled'],
        pulumi.decodeBool,
      ),
      notificationLevel: pulumi.decodeOptionalInput(
        map['notificationLevel'],
        (value) => value,
      ),
      notificationRecipients: pulumi.decodeOptionalInput(
        map['notificationRecipients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notificationType: pulumi.decodeOptionalInput(
        map['notificationType'],
        (value) => value,
      ),
      recipientType: pulumi.decodeOptionalInput(
        map['recipientType'],
        (value) => value,
      ),
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        RoleManagementPolicyRuleTarget.fromMap,
      ),
    );
  }
}
