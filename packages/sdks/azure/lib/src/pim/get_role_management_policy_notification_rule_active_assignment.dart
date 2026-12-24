// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_role_management_policy_notification_rule_active_assignment_admin_notification.dart';
import 'get_role_management_policy_notification_rule_active_assignment_approver_notification.dart';
import 'get_role_management_policy_notification_rule_active_assignment_assignee_notification.dart';

class const GetRoleManagementPolicyNotificationRuleActiveAssignment({
  /// A `notificationSettings` block as defined above.
  required final pulumi.Input<
    List<
      GetRoleManagementPolicyNotificationRuleActiveAssignmentAdminNotification
    >
  >
  adminNotifications,

  /// A `notificationSettings` block as defined above.
  required final pulumi.Input<
    List<
      GetRoleManagementPolicyNotificationRuleActiveAssignmentApproverNotification
    >
  >
  approverNotifications,

  /// A `notificationSettings` block as defined above.
  required final pulumi.Input<
    List<
      GetRoleManagementPolicyNotificationRuleActiveAssignmentAssigneeNotification
    >
  >
  assigneeNotifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminNotifications':
          pulumi.Input.mapInputValue<
            List<
              GetRoleManagementPolicyNotificationRuleActiveAssignmentAdminNotification
            >,
            List<Map<String, dynamic>>
          >(
            adminNotifications,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoleManagementPolicyNotificationRuleActiveAssignmentAdminNotification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'approverNotifications':
          pulumi.Input.mapInputValue<
            List<
              GetRoleManagementPolicyNotificationRuleActiveAssignmentApproverNotification
            >,
            List<Map<String, dynamic>>
          >(
            approverNotifications,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoleManagementPolicyNotificationRuleActiveAssignmentApproverNotification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'assigneeNotifications':
          pulumi.Input.mapInputValue<
            List<
              GetRoleManagementPolicyNotificationRuleActiveAssignmentAssigneeNotification
            >,
            List<Map<String, dynamic>>
          >(
            assigneeNotifications,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoleManagementPolicyNotificationRuleActiveAssignmentAssigneeNotification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminNotifications: pulumi.decodeInput(
        map['adminNotifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoleManagementPolicyNotificationRuleActiveAssignmentAdminNotification
              .fromMap,
        ),
      ),
      approverNotifications: pulumi.decodeInput(
        map['approverNotifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoleManagementPolicyNotificationRuleActiveAssignmentApproverNotification
              .fromMap,
        ),
      ),
      assigneeNotifications: pulumi.decodeInput(
        map['assigneeNotifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoleManagementPolicyNotificationRuleActiveAssignmentAssigneeNotification
              .fromMap,
        ),
      ),
    );
  }
}
