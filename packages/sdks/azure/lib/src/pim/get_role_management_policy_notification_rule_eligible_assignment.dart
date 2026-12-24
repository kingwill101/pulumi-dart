// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_role_management_policy_notification_rule_eligible_assignment_admin_notification.dart';
import 'get_role_management_policy_notification_rule_eligible_assignment_approver_notification.dart';
import 'get_role_management_policy_notification_rule_eligible_assignment_assignee_notification.dart';

class const GetRoleManagementPolicyNotificationRuleEligibleAssignment({
  /// A `notificationSettings` block as defined above.
  required final pulumi.Input<
    List<
      GetRoleManagementPolicyNotificationRuleEligibleAssignmentAdminNotification
    >
  >
  adminNotifications,

  /// A `notificationSettings` block as defined above.
  required final pulumi.Input<
    List<
      GetRoleManagementPolicyNotificationRuleEligibleAssignmentApproverNotification
    >
  >
  approverNotifications,

  /// A `notificationSettings` block as defined above.
  required final pulumi.Input<
    List<
      GetRoleManagementPolicyNotificationRuleEligibleAssignmentAssigneeNotification
    >
  >
  assigneeNotifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminNotifications':
          pulumi.Input.mapInputValue<
            List<
              GetRoleManagementPolicyNotificationRuleEligibleAssignmentAdminNotification
            >,
            List<Map<String, dynamic>>
          >(
            adminNotifications,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoleManagementPolicyNotificationRuleEligibleAssignmentAdminNotification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'approverNotifications':
          pulumi.Input.mapInputValue<
            List<
              GetRoleManagementPolicyNotificationRuleEligibleAssignmentApproverNotification
            >,
            List<Map<String, dynamic>>
          >(
            approverNotifications,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoleManagementPolicyNotificationRuleEligibleAssignmentApproverNotification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'assigneeNotifications':
          pulumi.Input.mapInputValue<
            List<
              GetRoleManagementPolicyNotificationRuleEligibleAssignmentAssigneeNotification
            >,
            List<Map<String, dynamic>>
          >(
            assigneeNotifications,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoleManagementPolicyNotificationRuleEligibleAssignmentAssigneeNotification,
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
          GetRoleManagementPolicyNotificationRuleEligibleAssignmentAdminNotification
              .fromMap,
        ),
      ),
      approverNotifications: pulumi.decodeInput(
        map['approverNotifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoleManagementPolicyNotificationRuleEligibleAssignmentApproverNotification
              .fromMap,
        ),
      ),
      assigneeNotifications: pulumi.decodeInput(
        map['assigneeNotifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoleManagementPolicyNotificationRuleEligibleAssignmentAssigneeNotification
              .fromMap,
        ),
      ),
    );
  }
}
