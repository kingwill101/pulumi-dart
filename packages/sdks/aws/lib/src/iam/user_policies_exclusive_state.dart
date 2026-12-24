// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering UserPoliciesExclusive resources.
class const UserPoliciesExclusiveState({
  /// A list of inline policy names to be assigned to the user. Policies attached to this user but not configured in this argument will be removed.
  final pulumi.Input<List<String>?>? policyNames,

  /// IAM user name.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyNames': ?policyNames,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyNames: pulumi.decodeOptionalInput(
        map['policyNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
