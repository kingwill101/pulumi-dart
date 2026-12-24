// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_role_management_policy_notification_rules_active_assignments_admin_notifications.dart';
import 'group_role_management_policy_notification_rules_active_assignments_approver_notifications.dart';
import 'group_role_management_policy_notification_rules_active_assignments_assignee_notifications.dart';

class const GroupRoleManagementPolicyNotificationRulesActiveAssignments({
  /// Admin notification settings
  final pulumi.Input<
    GroupRoleManagementPolicyNotificationRulesActiveAssignmentsAdminNotifications?
  >?
  adminNotifications,

  /// Approver notification settings
  final pulumi.Input<
    GroupRoleManagementPolicyNotificationRulesActiveAssignmentsApproverNotifications?
  >?
  approverNotifications,

  /// Assignee notification settings
  final pulumi.Input<
    GroupRoleManagementPolicyNotificationRulesActiveAssignmentsAssigneeNotifications?
  >?
  assigneeNotifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            GroupRoleManagementPolicyNotificationRulesActiveAssignmentsAdminNotifications,
            Map<String, dynamic>
          >(adminNotifications, (value) => value.toMap()),
      'approverNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            GroupRoleManagementPolicyNotificationRulesActiveAssignmentsApproverNotifications,
            Map<String, dynamic>
          >(approverNotifications, (value) => value.toMap()),
      'assigneeNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            GroupRoleManagementPolicyNotificationRulesActiveAssignmentsAssigneeNotifications,
            Map<String, dynamic>
          >(assigneeNotifications, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminNotifications: pulumi.decodeOptionalObjectInput(
        map['adminNotifications'],
        GroupRoleManagementPolicyNotificationRulesActiveAssignmentsAdminNotifications
            .fromMap,
      ),
      approverNotifications: pulumi.decodeOptionalObjectInput(
        map['approverNotifications'],
        GroupRoleManagementPolicyNotificationRulesActiveAssignmentsApproverNotifications
            .fromMap,
      ),
      assigneeNotifications: pulumi.decodeOptionalObjectInput(
        map['assigneeNotifications'],
        GroupRoleManagementPolicyNotificationRulesActiveAssignmentsAssigneeNotifications
            .fromMap,
      ),
    );
  }
}
