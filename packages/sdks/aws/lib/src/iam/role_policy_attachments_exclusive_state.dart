// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RolePolicyAttachmentsExclusive resources.
class const RolePolicyAttachmentsExclusiveState({
  /// A list of managed IAM policy ARNs to be attached to the role. Policies attached to this role but not configured in this argument will be removed.
  final pulumi.Input<List<String>?>? policyArns,

  /// IAM role name.
  final pulumi.Input<String?>? roleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policyArns': ?policyArns, 'roleName': ?roleName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyArns: pulumi.decodeOptionalInput(
        map['policyArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleName: pulumi.decodeOptionalInput(
        map['roleName'],
        pulumi.decodeString,
      ),
    );
  }
}
