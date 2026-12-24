// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_member_policy_permission_group.dart';
import 'get_account_member_policy_resource_group.dart';

class const GetAccountMemberPolicy({
  /// Allow or deny operations against the resources.
  /// Available values: "allow", "deny".
  required final pulumi.Input<String> access,

  /// Policy identifier.
  required final pulumi.Input<String> id,

  /// A set of permission groups that are specified to the policy.
  required final pulumi.Input<List<GetAccountMemberPolicyPermissionGroup>>
  permissionGroups,

  /// A list of resource groups that the policy applies to.
  required final pulumi.Input<List<GetAccountMemberPolicyResourceGroup>>
  resourceGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': access,
      'id': id,
      'permissionGroups':
          pulumi.Input.mapInputValue<
            List<GetAccountMemberPolicyPermissionGroup>,
            List<Map<String, dynamic>>
          >(
            permissionGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetAccountMemberPolicyPermissionGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroups':
          pulumi.Input.mapInputValue<
            List<GetAccountMemberPolicyResourceGroup>,
            List<Map<String, dynamic>>
          >(
            resourceGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetAccountMemberPolicyResourceGroup,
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
          GetAccountMemberPolicyPermissionGroup.fromMap,
        ),
      ),
      resourceGroups: pulumi.decodeInput(
        map['resourceGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccountMemberPolicyResourceGroup.fromMap,
        ),
      ),
    );
  }
}
