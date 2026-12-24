// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_management_policy_notification_rules_eligible_activations_admin_notifications.dart';
import 'role_management_policy_notification_rules_eligible_activations_approver_notifications.dart';
import 'role_management_policy_notification_rules_eligible_activations_assignee_notifications.dart';

class const RoleManagementPolicyNotificationRulesEligibleActivations({
  /// Admin notification settings
  final pulumi.Input<
    RoleManagementPolicyNotificationRulesEligibleActivationsAdminNotifications?
  >?
  adminNotifications,

  /// Approver notification settings
  final pulumi.Input<
    RoleManagementPolicyNotificationRulesEligibleActivationsApproverNotifications?
  >?
  approverNotifications,

  /// Assignee notification settings
  final pulumi.Input<
    RoleManagementPolicyNotificationRulesEligibleActivationsAssigneeNotifications?
  >?
  assigneeNotifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyNotificationRulesEligibleActivationsAdminNotifications,
            Map<String, dynamic>
          >(adminNotifications, (value) => value.toMap()),
      'approverNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyNotificationRulesEligibleActivationsApproverNotifications,
            Map<String, dynamic>
          >(approverNotifications, (value) => value.toMap()),
      'assigneeNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyNotificationRulesEligibleActivationsAssigneeNotifications,
            Map<String, dynamic>
          >(assigneeNotifications, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminNotifications: pulumi.decodeOptionalObjectInput(
        map['adminNotifications'],
        RoleManagementPolicyNotificationRulesEligibleActivationsAdminNotifications
            .fromMap,
      ),
      approverNotifications: pulumi.decodeOptionalObjectInput(
        map['approverNotifications'],
        RoleManagementPolicyNotificationRulesEligibleActivationsApproverNotifications
            .fromMap,
      ),
      assigneeNotifications: pulumi.decodeOptionalObjectInput(
        map['assigneeNotifications'],
        RoleManagementPolicyNotificationRulesEligibleActivationsAssigneeNotifications
            .fromMap,
      ),
    );
  }
}
