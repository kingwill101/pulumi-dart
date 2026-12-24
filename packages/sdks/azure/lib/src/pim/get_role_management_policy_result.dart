// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_role_management_policy_activation_rule.dart';
import 'get_role_management_policy_active_assignment_rule.dart';
import 'get_role_management_policy_eligible_assignment_rule.dart';
import 'get_role_management_policy_notification_rule.dart';

/// Result data returned by getRoleManagementPolicy.
class const GetRoleManagementPolicyResult({
  /// An `activationRules` block as defined below.
  final List<GetRoleManagementPolicyActivationRule>? activationRules,

  /// An `activeAssignmentRules` block as defined below.
  final List<GetRoleManagementPolicyActiveAssignmentRule>?
  activeAssignmentRules,

  /// (String) The description of this policy.
  final String? description,

  /// An `eligibleAssignmentRules` block as defined below.
  final List<GetRoleManagementPolicyEligibleAssignmentRule>?
  eligibleAssignmentRules,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// (String) The name of this policy, which is typically a UUID and may change over time.
  final String? name,

  /// A `notificationRules` block as defined below.
  final List<GetRoleManagementPolicyNotificationRule>? notificationRules,
  final String? roleDefinitionId,
  final String? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationRules': ?switch (activationRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRoleManagementPolicyActivationRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'activeAssignmentRules': ?switch (activeAssignmentRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRoleManagementPolicyActiveAssignmentRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'eligibleAssignmentRules': ?switch (eligibleAssignmentRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRoleManagementPolicyEligibleAssignmentRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'notificationRules': ?switch (notificationRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRoleManagementPolicyNotificationRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'roleDefinitionId': ?roleDefinitionId,
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationRules: pulumi.decodeOptional(
        map['activationRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoleManagementPolicyActivationRule.fromMap,
        ),
      ),
      activeAssignmentRules: pulumi.decodeOptional(
        map['activeAssignmentRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoleManagementPolicyActiveAssignmentRule.fromMap,
        ),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      eligibleAssignmentRules: pulumi.decodeOptional(
        map['eligibleAssignmentRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoleManagementPolicyEligibleAssignmentRule.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notificationRules: pulumi.decodeOptional(
        map['notificationRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoleManagementPolicyNotificationRule.fromMap,
        ),
      ),
      roleDefinitionId: pulumi.decodeOptional(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
    );
  }
}
