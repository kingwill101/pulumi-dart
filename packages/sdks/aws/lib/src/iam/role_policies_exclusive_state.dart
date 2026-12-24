// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RolePoliciesExclusive resources.
class const RolePoliciesExclusiveState({
  /// A list of inline policy names to be assigned to the role. Policies attached to this role but not configured in this argument will be removed.
  final pulumi.Input<List<String>?>? policyNames,

  /// IAM role name.
  final pulumi.Input<String?>? roleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyNames': ?policyNames,
      'roleName': ?roleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyNames: pulumi.decodeOptionalInput(
        map['policyNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleName: pulumi.decodeOptionalInput(
        map['roleName'],
        pulumi.decodeString,
      ),
    );
  }
}
