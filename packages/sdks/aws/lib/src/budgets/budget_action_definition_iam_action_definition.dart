// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BudgetActionDefinitionIamActionDefinition({
  /// List of groups to be attached. There must be at least one group.
  final pulumi.Input<List<String>?>? groups,

  /// ARN of the policy to be attached.
  required final pulumi.Input<String> policyArn,

  /// List of roles to be attached. There must be at least one role.
  final pulumi.Input<List<String>?>? roles,

  /// List of users to be attached. There must be at least one user.
  final pulumi.Input<List<String>?>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groups': ?groups,
      'policyArn': policyArn,
      'roles': ?roles,
      'users': ?users,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groups: pulumi.decodeOptionalInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      policyArn: pulumi.decodeInput(map['policyArn'], pulumi.decodeString),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      users: pulumi.decodeOptionalInput(
        map['users'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
