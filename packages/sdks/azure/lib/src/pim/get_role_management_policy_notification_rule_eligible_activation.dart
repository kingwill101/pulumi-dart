// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_role_management_policy_notification_rule_eligible_activation_admin_notification.dart';
import 'get_role_management_policy_notification_rule_eligible_activation_approver_notification.dart';
import 'get_role_management_policy_notification_rule_eligible_activation_assignee_notification.dart';

class const GetRoleManagementPolicyNotificationRuleEligibleActivation({
  /// A `notificationSettings` block as defined above.
  required final pulumi.Input<
    List<
      GetRoleManagementPolicyNotificationRuleEligibleActivationAdminNotification
    >
  >
  adminNotifications,

  /// A `notificationSettings` block as defined above.
  required final pulumi.Input<
    List<
      GetRoleManagementPolicyNotificationRuleEligibleActivationApproverNotification
    >
  >
  approverNotifications,

  /// A `notificationSettings` block as defined above.
  required final pulumi.Input<
    List<
      GetRoleManagementPolicyNotificationRuleEligibleActivationAssigneeNotification
    >
  >
  assigneeNotifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminNotifications':
          pulumi.Input.mapInputValue<
            List<
              GetRoleManagementPolicyNotificationRuleEligibleActivationAdminNotification
            >,
            List<Map<String, dynamic>>
          >(
            adminNotifications,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoleManagementPolicyNotificationRuleEligibleActivationAdminNotification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'approverNotifications':
          pulumi.Input.mapInputValue<
            List<
              GetRoleManagementPolicyNotificationRuleEligibleActivationApproverNotification
            >,
            List<Map<String, dynamic>>
          >(
            approverNotifications,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoleManagementPolicyNotificationRuleEligibleActivationApproverNotification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'assigneeNotifications':
          pulumi.Input.mapInputValue<
            List<
              GetRoleManagementPolicyNotificationRuleEligibleActivationAssigneeNotification
            >,
            List<Map<String, dynamic>>
          >(
            assigneeNotifications,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoleManagementPolicyNotificationRuleEligibleActivationAssigneeNotification,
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
          GetRoleManagementPolicyNotificationRuleEligibleActivationAdminNotification
              .fromMap,
        ),
      ),
      approverNotifications: pulumi.decodeInput(
        map['approverNotifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoleManagementPolicyNotificationRuleEligibleActivationApproverNotification
              .fromMap,
        ),
      ),
      assigneeNotifications: pulumi.decodeInput(
        map['assigneeNotifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoleManagementPolicyNotificationRuleEligibleActivationAssigneeNotification
              .fromMap,
        ),
      ),
    );
  }
}
