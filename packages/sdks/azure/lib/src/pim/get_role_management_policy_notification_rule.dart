// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_role_management_policy_notification_rule_active_assignment.dart';
import 'get_role_management_policy_notification_rule_eligible_activation.dart';
import 'get_role_management_policy_notification_rule_eligible_assignment.dart';

class const GetRoleManagementPolicyNotificationRule({
  /// A `notificationTarget` block as defined below with the details of notfications on active role assignments.
  required final pulumi.Input<
    List<GetRoleManagementPolicyNotificationRuleActiveAssignment>
  >
  activeAssignments,

  /// A `notificationTarget` block as defined below with the details of notifications on activation of eligible role.
  required final pulumi.Input<
    List<GetRoleManagementPolicyNotificationRuleEligibleActivation>
  >
  eligibleActivations,

  /// A `notificationTarget` block as defined below with the details of notifications on eligible role assignments.
  required final pulumi.Input<
    List<GetRoleManagementPolicyNotificationRuleEligibleAssignment>
  >
  eligibleAssignments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeAssignments':
          pulumi.Input.mapInputValue<
            List<GetRoleManagementPolicyNotificationRuleActiveAssignment>,
            List<Map<String, dynamic>>
          >(
            activeAssignments,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoleManagementPolicyNotificationRuleActiveAssignment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'eligibleActivations':
          pulumi.Input.mapInputValue<
            List<GetRoleManagementPolicyNotificationRuleEligibleActivation>,
            List<Map<String, dynamic>>
          >(
            eligibleActivations,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoleManagementPolicyNotificationRuleEligibleActivation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'eligibleAssignments':
          pulumi.Input.mapInputValue<
            List<GetRoleManagementPolicyNotificationRuleEligibleAssignment>,
            List<Map<String, dynamic>>
          >(
            eligibleAssignments,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoleManagementPolicyNotificationRuleEligibleAssignment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeAssignments: pulumi.decodeInput(
        map['activeAssignments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoleManagementPolicyNotificationRuleActiveAssignment.fromMap,
        ),
      ),
      eligibleActivations: pulumi.decodeInput(
        map['eligibleActivations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoleManagementPolicyNotificationRuleEligibleActivation.fromMap,
        ),
      ),
      eligibleAssignments: pulumi.decodeInput(
        map['eligibleAssignments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoleManagementPolicyNotificationRuleEligibleAssignment.fromMap,
        ),
      ),
    );
  }
}
