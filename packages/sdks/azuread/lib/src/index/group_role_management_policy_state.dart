// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_role_management_policy_activation_rules.dart';
import 'group_role_management_policy_active_assignment_rules.dart';
import 'group_role_management_policy_eligible_assignment_rules.dart';
import 'group_role_management_policy_notification_rules.dart';

/// Input properties used for looking up and filtering GroupRoleManagementPolicy resources.
class const GroupRoleManagementPolicyState({
  /// An `activationRules` block as defined below.
  final pulumi.Input<GroupRoleManagementPolicyActivationRules?>?
  activationRules,

  /// An `activeAssignmentRules` block as defined below.
  final pulumi.Input<GroupRoleManagementPolicyActiveAssignmentRules?>?
  activeAssignmentRules,

  /// (String) The description of this policy.
  final pulumi.Input<String?>? description,

  /// (String) The display name of this policy.
  final pulumi.Input<String?>? displayName,

  /// An `eligibleAssignmentRules` block as defined below.
  final pulumi.Input<GroupRoleManagementPolicyEligibleAssignmentRules?>?
  eligibleAssignmentRules,

  /// The ID of the Azure AD group for which the policy applies.
  final pulumi.Input<String?>? groupId,

  /// A `notificationRules` block as defined below.
  final pulumi.Input<GroupRoleManagementPolicyNotificationRules?>?
  notificationRules,

  /// The type of assignment this policy covers. Can be either `member` or `owner`.
  final pulumi.Input<String?>? roleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationRules':
          ?pulumi.Input.mapOptionalInputValue<
            GroupRoleManagementPolicyActivationRules,
            Map<String, dynamic>
          >(activationRules, (value) => value.toMap()),
      'activeAssignmentRules':
          ?pulumi.Input.mapOptionalInputValue<
            GroupRoleManagementPolicyActiveAssignmentRules,
            Map<String, dynamic>
          >(activeAssignmentRules, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'eligibleAssignmentRules':
          ?pulumi.Input.mapOptionalInputValue<
            GroupRoleManagementPolicyEligibleAssignmentRules,
            Map<String, dynamic>
          >(eligibleAssignmentRules, (value) => value.toMap()),
      'groupId': ?groupId,
      'notificationRules':
          ?pulumi.Input.mapOptionalInputValue<
            GroupRoleManagementPolicyNotificationRules,
            Map<String, dynamic>
          >(notificationRules, (value) => value.toMap()),
      'roleId': ?roleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationRules: pulumi.decodeOptionalObjectInput(
        map['activationRules'],
        GroupRoleManagementPolicyActivationRules.fromMap,
      ),
      activeAssignmentRules: pulumi.decodeOptionalObjectInput(
        map['activeAssignmentRules'],
        GroupRoleManagementPolicyActiveAssignmentRules.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      eligibleAssignmentRules: pulumi.decodeOptionalObjectInput(
        map['eligibleAssignmentRules'],
        GroupRoleManagementPolicyEligibleAssignmentRules.fromMap,
      ),
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      notificationRules: pulumi.decodeOptionalObjectInput(
        map['notificationRules'],
        GroupRoleManagementPolicyNotificationRules.fromMap,
      ),
      roleId: pulumi.decodeOptionalInput(map['roleId'], pulumi.decodeString),
    );
  }
}
