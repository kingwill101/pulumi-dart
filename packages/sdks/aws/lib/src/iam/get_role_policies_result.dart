// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRolePolicies.
class const GetRolePoliciesResult({
  /// Set of inline policy names associated with the role.
  final List<String>? policyNames,
  final String? roleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyNames': ?policyNames,
      'roleName': ?roleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyNames: pulumi.decodeOptional(
        map['policyNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleName: pulumi.decodeOptional(map['roleName'], pulumi.decodeString),
    );
  }
}
