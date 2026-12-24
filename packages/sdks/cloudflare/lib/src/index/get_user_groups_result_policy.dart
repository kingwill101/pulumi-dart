// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_groups_result_policy_permission_group.dart';
import 'get_user_groups_result_policy_resource_group.dart';

class const GetUserGroupsResultPolicy({
  /// Allow or deny operations against the resources.
  /// Available values: "allow", "deny".
  required final pulumi.Input<String> access,

  /// Policy identifier.
  required final pulumi.Input<String> id,

  /// A set of permission groups that are specified to the policy.
  required final pulumi.Input<List<GetUserGroupsResultPolicyPermissionGroup>>
  permissionGroups,

  /// A list of resource groups that the policy applies to.
  required final pulumi.Input<List<GetUserGroupsResultPolicyResourceGroup>>
  resourceGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': access,
      'id': id,
      'permissionGroups':
          pulumi.Input.mapInputValue<
            List<GetUserGroupsResultPolicyPermissionGroup>,
            List<Map<String, dynamic>>
          >(
            permissionGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserGroupsResultPolicyPermissionGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroups':
          pulumi.Input.mapInputValue<
            List<GetUserGroupsResultPolicyResourceGroup>,
            List<Map<String, dynamic>>
          >(
            resourceGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserGroupsResultPolicyResourceGroup,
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
          GetUserGroupsResultPolicyPermissionGroup.fromMap,
        ),
      ),
      resourceGroups: pulumi.decodeInput(
        map['resourceGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserGroupsResultPolicyResourceGroup.fromMap,
        ),
      ),
    );
  }
}
