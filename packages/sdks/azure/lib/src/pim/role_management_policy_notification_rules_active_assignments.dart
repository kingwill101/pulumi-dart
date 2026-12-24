// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_management_policy_notification_rules_active_assignments_admin_notifications.dart';
import 'role_management_policy_notification_rules_active_assignments_approver_notifications.dart';
import 'role_management_policy_notification_rules_active_assignments_assignee_notifications.dart';

class const RoleManagementPolicyNotificationRulesActiveAssignments({
  /// Admin notification settings
  final pulumi.Input<
    RoleManagementPolicyNotificationRulesActiveAssignmentsAdminNotifications?
  >?
  adminNotifications,

  /// Approver notification settings
  final pulumi.Input<
    RoleManagementPolicyNotificationRulesActiveAssignmentsApproverNotifications?
  >?
  approverNotifications,

  /// Assignee notification settings
  final pulumi.Input<
    RoleManagementPolicyNotificationRulesActiveAssignmentsAssigneeNotifications?
  >?
  assigneeNotifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyNotificationRulesActiveAssignmentsAdminNotifications,
            Map<String, dynamic>
          >(adminNotifications, (value) => value.toMap()),
      'approverNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyNotificationRulesActiveAssignmentsApproverNotifications,
            Map<String, dynamic>
          >(approverNotifications, (value) => value.toMap()),
      'assigneeNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyNotificationRulesActiveAssignmentsAssigneeNotifications,
            Map<String, dynamic>
          >(assigneeNotifications, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminNotifications: pulumi.decodeOptionalObjectInput(
        map['adminNotifications'],
        RoleManagementPolicyNotificationRulesActiveAssignmentsAdminNotifications
            .fromMap,
      ),
      approverNotifications: pulumi.decodeOptionalObjectInput(
        map['approverNotifications'],
        RoleManagementPolicyNotificationRulesActiveAssignmentsApproverNotifications
            .fromMap,
      ),
      assigneeNotifications: pulumi.decodeOptionalObjectInput(
        map['assigneeNotifications'],
        RoleManagementPolicyNotificationRulesActiveAssignmentsAssigneeNotifications
            .fromMap,
      ),
    );
  }
}
