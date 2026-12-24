// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_role_management_policy_notification_rules_eligible_assignments_admin_notifications.dart';
import 'group_role_management_policy_notification_rules_eligible_assignments_approver_notifications.dart';
import 'group_role_management_policy_notification_rules_eligible_assignments_assignee_notifications.dart';

class const GroupRoleManagementPolicyNotificationRulesEligibleAssignments({
  /// Admin notification settings
  final pulumi.Input<
    GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsAdminNotifications?
  >?
  adminNotifications,

  /// Approver notification settings
  final pulumi.Input<
    GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsApproverNotifications?
  >?
  approverNotifications,

  /// Assignee notification settings
  final pulumi.Input<
    GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsAssigneeNotifications?
  >?
  assigneeNotifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsAdminNotifications,
            Map<String, dynamic>
          >(adminNotifications, (value) => value.toMap()),
      'approverNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsApproverNotifications,
            Map<String, dynamic>
          >(approverNotifications, (value) => value.toMap()),
      'assigneeNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsAssigneeNotifications,
            Map<String, dynamic>
          >(assigneeNotifications, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminNotifications: pulumi.decodeOptionalObjectInput(
        map['adminNotifications'],
        GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsAdminNotifications
            .fromMap,
      ),
      approverNotifications: pulumi.decodeOptionalObjectInput(
        map['approverNotifications'],
        GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsApproverNotifications
            .fromMap,
      ),
      assigneeNotifications: pulumi.decodeOptionalObjectInput(
        map['assigneeNotifications'],
        GroupRoleManagementPolicyNotificationRulesEligibleAssignmentsAssigneeNotifications
            .fromMap,
      ),
    );
  }
}
