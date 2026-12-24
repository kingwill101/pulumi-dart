// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_management_policy_notification_rules_eligible_assignments_admin_notifications.dart';
import 'role_management_policy_notification_rules_eligible_assignments_approver_notifications.dart';
import 'role_management_policy_notification_rules_eligible_assignments_assignee_notifications.dart';

class const RoleManagementPolicyNotificationRulesEligibleAssignments({
  /// Admin notification settings
  final pulumi.Input<
    RoleManagementPolicyNotificationRulesEligibleAssignmentsAdminNotifications?
  >?
  adminNotifications,

  /// Approver notification settings
  final pulumi.Input<
    RoleManagementPolicyNotificationRulesEligibleAssignmentsApproverNotifications?
  >?
  approverNotifications,

  /// Assignee notification settings
  final pulumi.Input<
    RoleManagementPolicyNotificationRulesEligibleAssignmentsAssigneeNotifications?
  >?
  assigneeNotifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyNotificationRulesEligibleAssignmentsAdminNotifications,
            Map<String, dynamic>
          >(adminNotifications, (value) => value.toMap()),
      'approverNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyNotificationRulesEligibleAssignmentsApproverNotifications,
            Map<String, dynamic>
          >(approverNotifications, (value) => value.toMap()),
      'assigneeNotifications':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyNotificationRulesEligibleAssignmentsAssigneeNotifications,
            Map<String, dynamic>
          >(assigneeNotifications, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminNotifications: pulumi.decodeOptionalObjectInput(
        map['adminNotifications'],
        RoleManagementPolicyNotificationRulesEligibleAssignmentsAdminNotifications
            .fromMap,
      ),
      approverNotifications: pulumi.decodeOptionalObjectInput(
        map['approverNotifications'],
        RoleManagementPolicyNotificationRulesEligibleAssignmentsApproverNotifications
            .fromMap,
      ),
      assigneeNotifications: pulumi.decodeOptionalObjectInput(
        map['assigneeNotifications'],
        RoleManagementPolicyNotificationRulesEligibleAssignmentsAssigneeNotifications
            .fromMap,
      ),
    );
  }
}
