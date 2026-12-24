// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_token_policy_permission_group.dart';

class const AccountTokenPolicy({
  /// Allow or deny operations against the resources.
  /// Available values: "allow", "deny".
  required final pulumi.Input<String> effect,

  /// A set of permission groups that are specified to the policy.
  required final pulumi.Input<List<AccountTokenPolicyPermissionGroup>>
  permissionGroups,

  /// A json object representing the resources that are specified to the policy.
  required final pulumi.Input<String> resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effect': effect,
      'permissionGroups':
          pulumi.Input.mapInputValue<
            List<AccountTokenPolicyPermissionGroup>,
            List<Map<String, dynamic>>
          >(
            permissionGroups,
            (value) =>
                pulumi.Input.encodeList<
                  AccountTokenPolicyPermissionGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resources': resources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effect: pulumi.decodeInput(map['effect'], pulumi.decodeString),
      permissionGroups: pulumi.decodeInput(
        map['permissionGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          AccountTokenPolicyPermissionGroup.fromMap,
        ),
      ),
      resources: pulumi.decodeInput(map['resources'], pulumi.decodeString),
    );
  }
}
