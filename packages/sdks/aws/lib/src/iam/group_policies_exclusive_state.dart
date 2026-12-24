// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GroupPoliciesExclusive resources.
class const GroupPoliciesExclusiveState({
  /// IAM group name.
  final pulumi.Input<String?>? groupName,

  /// A list of inline policy names to be assigned to the group. Policies attached to this group but not configured in this argument will be removed.
  final pulumi.Input<List<String>?>? policyNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupName': ?groupName,
      'policyNames': ?policyNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupName: pulumi.decodeOptionalInput(
        map['groupName'],
        pulumi.decodeString,
      ),
      policyNames: pulumi.decodeOptionalInput(
        map['policyNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
