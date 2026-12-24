// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRolePolicyAttachmentsAttachedPolicy({
  /// ARN of the attached managed policy.
  required final pulumi.Input<String> policyArn,

  /// Name of the attached managed policy.
  required final pulumi.Input<String> policyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policyArn': policyArn, 'policyName': policyName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyArn: pulumi.decodeInput(map['policyArn'], pulumi.decodeString),
      policyName: pulumi.decodeInput(map['policyName'], pulumi.decodeString),
    );
  }
}
