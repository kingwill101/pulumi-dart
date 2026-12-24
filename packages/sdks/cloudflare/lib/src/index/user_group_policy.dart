// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_group_policy_permission_group.dart';
import 'user_group_policy_resource_group.dart';

class const UserGroupPolicy({
  /// Allow or deny operations against the resources.
  /// Available values: "allow", "deny".
  required final pulumi.Input<String> access,

  /// A set of permission groups that are specified to the policy.
  required final pulumi.Input<List<UserGroupPolicyPermissionGroup>>
  permissionGroups,

  /// A set of resource groups that are specified to the policy.
  required final pulumi.Input<List<UserGroupPolicyResourceGroup>>
  resourceGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': access,
      'permissionGroups':
          pulumi.Input.mapInputValue<
            List<UserGroupPolicyPermissionGroup>,
            List<Map<String, dynamic>>
          >(
            permissionGroups,
            (value) =>
                pulumi.Input.encodeList<
                  UserGroupPolicyPermissionGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroups':
          pulumi.Input.mapInputValue<
            List<UserGroupPolicyResourceGroup>,
            List<Map<String, dynamic>>
          >(
            resourceGroups,
            (value) =>
                pulumi.Input.encodeList<
                  UserGroupPolicyResourceGroup,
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
          UserGroupPolicyPermissionGroup.fromMap,
        ),
      ),
      resourceGroups: pulumi.decodeInput(
        map['resourceGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          UserGroupPolicyResourceGroup.fromMap,
        ),
      ),
    );
  }
}
