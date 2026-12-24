// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_management_policy_notification_rules_active_assignments.dart';
import 'role_management_policy_notification_rules_eligible_activations.dart';
import 'role_management_policy_notification_rules_eligible_assignments.dart';

class const RoleManagementPolicyNotificationRules({
  /// A `notificationTarget` block as defined below to configure notfications on active role assignments.
  final pulumi.Input<RoleManagementPolicyNotificationRulesActiveAssignments?>?
  activeAssignments,

  /// A `notificationTarget` block as defined below for configuring notifications on activation of eligible role.
  final pulumi.Input<RoleManagementPolicyNotificationRulesEligibleActivations?>?
  eligibleActivations,

  /// A `notificationTarget` block as defined below to configure notification on eligible role assignments.
  final pulumi.Input<RoleManagementPolicyNotificationRulesEligibleAssignments?>?
  eligibleAssignments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeAssignments':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyNotificationRulesActiveAssignments,
            Map<String, dynamic>
          >(activeAssignments, (value) => value.toMap()),
      'eligibleActivations':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyNotificationRulesEligibleActivations,
            Map<String, dynamic>
          >(eligibleActivations, (value) => value.toMap()),
      'eligibleAssignments':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyNotificationRulesEligibleAssignments,
            Map<String, dynamic>
          >(eligibleAssignments, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeAssignments: pulumi.decodeOptionalObjectInput(
        map['activeAssignments'],
        RoleManagementPolicyNotificationRulesActiveAssignments.fromMap,
      ),
      eligibleActivations: pulumi.decodeOptionalObjectInput(
        map['eligibleActivations'],
        RoleManagementPolicyNotificationRulesEligibleActivations.fromMap,
      ),
      eligibleAssignments: pulumi.decodeOptionalObjectInput(
        map['eligibleAssignments'],
        RoleManagementPolicyNotificationRulesEligibleAssignments.fromMap,
      ),
    );
  }
}
