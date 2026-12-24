// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_management_policy_rule_target_response.dart';

/// The role management policy notification rule.
class const RoleManagementPolicyNotificationRuleResponse({
  /// The id of the rule.
  final pulumi.Input<String?>? id,

  /// Determines if the notification will be sent to the recipient type specified in the policy rule.
  final pulumi.Input<bool?>? isDefaultRecipientsEnabled,

  /// The notification level.
  final pulumi.Input<String?>? notificationLevel,

  /// The list of notification recipients.
  final pulumi.Input<List<String>?>? notificationRecipients,

  /// The type of notification.
  final pulumi.Input<String?>? notificationType,

  /// The recipient type.
  final pulumi.Input<String?>? recipientType,

  /// The type of rule
  /// Expected value is 'RoleManagementPolicyNotificationRule'.
  required final pulumi.Input<String> ruleType,

  /// The target of the current rule.
  final pulumi.Input<RoleManagementPolicyRuleTargetResponse?>? target,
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
            RoleManagementPolicyRuleTargetResponse,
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
        pulumi.decodeString,
      ),
      notificationRecipients: pulumi.decodeOptionalInput(
        map['notificationRecipients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notificationType: pulumi.decodeOptionalInput(
        map['notificationType'],
        pulumi.decodeString,
      ),
      recipientType: pulumi.decodeOptionalInput(
        map['recipientType'],
        pulumi.decodeString,
      ),
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        RoleManagementPolicyRuleTargetResponse.fromMap,
      ),
    );
  }
}
