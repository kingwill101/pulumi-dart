// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RolePolicyAttachment resources.
class const RolePolicyAttachmentState({
  /// The ARN of the policy you want to apply
  final pulumi.Input<String?>? policyArn,

  /// The name of the IAM role to which the policy should be applied
  final pulumi.Input<dynamic>? role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policyArn': ?policyArn, 'role': ?role};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyArn: pulumi.decodeOptionalInput(
        map['policyArn'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptionalInput(map['role'], (value) => value),
    );
  }
}
