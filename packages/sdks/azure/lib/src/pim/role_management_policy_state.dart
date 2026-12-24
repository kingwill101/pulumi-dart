// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_management_policy_activation_rules.dart';
import 'role_management_policy_active_assignment_rules.dart';
import 'role_management_policy_eligible_assignment_rules.dart';
import 'role_management_policy_notification_rules.dart';

/// Input properties used for looking up and filtering RoleManagementPolicy resources.
class const RoleManagementPolicyState({
  /// An `activationRules` block as defined below.
  final pulumi.Input<RoleManagementPolicyActivationRules?>? activationRules,

  /// An `activeAssignmentRules` block as defined below.
  final pulumi.Input<RoleManagementPolicyActiveAssignmentRules?>?
  activeAssignmentRules,

  /// (String) The description of this policy.
  final pulumi.Input<String?>? description,

  /// An `eligibleAssignmentRules` block as defined below.
  final pulumi.Input<RoleManagementPolicyEligibleAssignmentRules?>?
  eligibleAssignmentRules,

  /// (String) The name of this policy, which is typically a UUID and may change over time.
  final pulumi.Input<String?>? name,

  /// A `notificationRules` block as defined below.
  final pulumi.Input<RoleManagementPolicyNotificationRules?>? notificationRules,

  /// The scoped Role Definition ID of the role for which this policy will apply. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? roleDefinitionId,

  /// The scope to which this Role Management Policy will apply. Can refer to a management group, a subscription, a resource group or a resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationRules':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyActivationRules,
            Map<String, dynamic>
          >(activationRules, (value) => value.toMap()),
      'activeAssignmentRules':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyActiveAssignmentRules,
            Map<String, dynamic>
          >(activeAssignmentRules, (value) => value.toMap()),
      'description': ?description,
      'eligibleAssignmentRules':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyEligibleAssignmentRules,
            Map<String, dynamic>
          >(eligibleAssignmentRules, (value) => value.toMap()),
      'name': ?name,
      'notificationRules':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyNotificationRules,
            Map<String, dynamic>
          >(notificationRules, (value) => value.toMap()),
      'roleDefinitionId': ?roleDefinitionId,
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationRules: pulumi.decodeOptionalObjectInput(
        map['activationRules'],
        RoleManagementPolicyActivationRules.fromMap,
      ),
      activeAssignmentRules: pulumi.decodeOptionalObjectInput(
        map['activeAssignmentRules'],
        RoleManagementPolicyActiveAssignmentRules.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      eligibleAssignmentRules: pulumi.decodeOptionalObjectInput(
        map['eligibleAssignmentRules'],
        RoleManagementPolicyEligibleAssignmentRules.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notificationRules: pulumi.decodeOptionalObjectInput(
        map['notificationRules'],
        RoleManagementPolicyNotificationRules.fromMap,
      ),
      roleDefinitionId: pulumi.decodeOptionalInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
    );
  }
}
