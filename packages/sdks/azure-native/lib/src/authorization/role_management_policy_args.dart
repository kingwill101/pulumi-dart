// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_role_management_policy_args_doc}
/// The set of arguments for RoleManagementPolicy.
/// {@endtemplate}
/// {@macro pulumi_authorization_role_management_policy_args_doc}
class const RoleManagementPolicyArgs({
  /// The role management policy description.
  final pulumi.Input<String?>? description,

  /// The role management policy display name.
  final pulumi.Input<String?>? displayName,

  /// The role management policy is default policy.
  final pulumi.Input<bool?>? isOrganizationDefault,

  /// The name (guid) of the role management policy to get.
  final pulumi.Input<String?>? roleManagementPolicyName,

  /// The rule applied to the policy.
  final pulumi.Input<List<dynamic>?>? rules,

  /// The role management policy scope.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'isOrganizationDefault': ?isOrganizationDefault,
      'roleManagementPolicyName': ?roleManagementPolicyName,
      'rules': ?rules,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      isOrganizationDefault: pulumi.decodeOptionalInput(
        map['isOrganizationDefault'],
        pulumi.decodeBool,
      ),
      roleManagementPolicyName: pulumi.decodeOptionalInput(
        map['roleManagementPolicyName'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
