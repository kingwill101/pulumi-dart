// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_token_policy_permission_group.dart';

class const GetAccountTokenPolicy({
  /// Allow or deny operations against the resources.
  /// Available values: "allow", "deny".
  required final pulumi.Input<String> effect,

  /// Policy identifier.
  required final pulumi.Input<String> id,

  /// A set of permission groups that are specified to the policy.
  required final pulumi.Input<List<GetAccountTokenPolicyPermissionGroup>>
  permissionGroups,

  /// A list of resource names that the policy applies to.
  required final pulumi.Input<Map<String, String>> resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effect': effect,
      'id': id,
      'permissionGroups':
          pulumi.Input.mapInputValue<
            List<GetAccountTokenPolicyPermissionGroup>,
            List<Map<String, dynamic>>
          >(
            permissionGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetAccountTokenPolicyPermissionGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resources': resources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effect: pulumi.decodeInput(map['effect'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      permissionGroups: pulumi.decodeInput(
        map['permissionGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccountTokenPolicyPermissionGroup.fromMap,
        ),
      ),
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
