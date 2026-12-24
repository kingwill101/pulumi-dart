// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_members_result_policy_permission_group.dart';
import 'get_account_members_result_policy_resource_group.dart';

class const GetAccountMembersResultPolicy({
  /// Allow or deny operations against the resources.
  /// Available values: "allow", "deny".
  required final pulumi.Input<String> access,

  /// Policy identifier.
  required final pulumi.Input<String> id,

  /// A set of permission groups that are specified to the policy.
  required final pulumi.Input<
    List<GetAccountMembersResultPolicyPermissionGroup>
  >
  permissionGroups,

  /// A list of resource groups that the policy applies to.
  required final pulumi.Input<List<GetAccountMembersResultPolicyResourceGroup>>
  resourceGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': access,
      'id': id,
      'permissionGroups':
          pulumi.Input.mapInputValue<
            List<GetAccountMembersResultPolicyPermissionGroup>,
            List<Map<String, dynamic>>
          >(
            permissionGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetAccountMembersResultPolicyPermissionGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroups':
          pulumi.Input.mapInputValue<
            List<GetAccountMembersResultPolicyResourceGroup>,
            List<Map<String, dynamic>>
          >(
            resourceGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetAccountMembersResultPolicyResourceGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeInput(map['access'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      permissionGroups: pulumi.decodeInput(
        map['permissionGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccountMembersResultPolicyPermissionGroup.fromMap,
        ),
      ),
      resourceGroups: pulumi.decodeInput(
        map['resourceGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccountMembersResultPolicyResourceGroup.fromMap,
        ),
      ),
    );
  }
}
