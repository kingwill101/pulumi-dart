// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_role_management_policy_notification_rules_eligible_activations_admin_notifications.dart';
import 'group_role_management_policy_notification_rules_eligible_activations_approver_notifications.dart';
import 'group_role_management_policy_notification_rules_eligible_activations_assignee_notifications.dart';

class const GroupRoleManagementPolicyNotificationRulesEligibleActivations({
  /// Admin notification settings
  final pulumi.Input<
    GroupRoleManagementPolicyNotificationRulesEligibleActivationsAdminNotifications?
  >?
  adminNotifications,

  /// Approver notification settings
  final pulumi.Input<
    GroupRoleManagementPolicyNotificationRulesEligibleActivationsApproverNotifications?
  >?
  approverNotifications,

  /// Assignee notification settings
  final pulumi.Input<
    GroupRoleManagementPolicyNotificationRulesEligibleActivationsAssigneeNotifications?
  >?
  assigneeNotifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            GroupRoleManagementPolicyNotificationRulesEligibleActivationsAdminNotifications,
            Map<String, dynamic>
          >(adminNotifications, (value) => value.toMap()),
      'approverNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            GroupRoleManagementPolicyNotificationRulesEligibleActivationsApproverNotifications,
            Map<String, dynamic>
          >(approverNotifications, (value) => value.toMap()),
      'assigneeNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            GroupRoleManagementPolicyNotificationRulesEligibleActivationsAssigneeNotifications,
            Map<String, dynamic>
          >(assigneeNotifications, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminNotifications: pulumi.decodeOptionalObjectInput(
        map['adminNotifications'],
        GroupRoleManagementPolicyNotificationRulesEligibleActivationsAdminNotifications
            .fromMap,
      ),
      approverNotifications: pulumi.decodeOptionalObjectInput(
        map['approverNotifications'],
        GroupRoleManagementPolicyNotificationRulesEligibleActivationsApproverNotifications
            .fromMap,
      ),
      assigneeNotifications: pulumi.decodeOptionalObjectInput(
        map['assigneeNotifications'],
        GroupRoleManagementPolicyNotificationRulesEligibleActivationsAssigneeNotifications
            .fromMap,
      ),
    );
  }
}
