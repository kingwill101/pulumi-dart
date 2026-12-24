// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_member_policy_permission_group.dart';
import 'account_member_policy_resource_group.dart';

class const AccountMemberPolicy({
  /// Allow or deny operations against the resources.
  /// Available values: "allow", "deny".
  required final pulumi.Input<String> access,

  /// A set of permission groups that are specified to the policy.
  required final pulumi.Input<List<AccountMemberPolicyPermissionGroup>>
  permissionGroups,

  /// A list of resource groups that the policy applies to.
  required final pulumi.Input<List<AccountMemberPolicyResourceGroup>>
  resourceGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': access,
      'permissionGroups':
          pulumi.Input.mapInputValue<
            List<AccountMemberPolicyPermissionGroup>,
            List<Map<String, dynamic>>
          >(
            permissionGroups,
            (value) =>
                pulumi.Input.encodeList<
                  AccountMemberPolicyPermissionGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroups':
          pulumi.Input.mapInputValue<
            List<AccountMemberPolicyResourceGroup>,
            List<Map<String, dynamic>>
          >(
            resourceGroups,
            (value) =>
                pulumi.Input.encodeList<
                  AccountMemberPolicyResourceGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeInput(map['access'], pulumi.decodeString),
      permissionGroups: pulumi.decodeInput(
        map['permissionGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          AccountMemberPolicyPermissionGroup.fromMap,
        ),
      ),
      resourceGroups: pulumi.decodeInput(
        map['resourceGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          AccountMemberPolicyResourceGroup.fromMap,
        ),
      ),
    );
  }
}
