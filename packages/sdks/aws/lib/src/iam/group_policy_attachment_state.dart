// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GroupPolicyAttachment resources.
class const GroupPolicyAttachmentState({
  /// The group the policy should be applied to
  final pulumi.Input<dynamic>? group,

  /// The ARN of the policy you want to apply
  final pulumi.Input<String?>? policyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'group': ?group, 'policyArn': ?policyArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeOptionalInput(map['group'], (value) => value),
      policyArn: pulumi.decodeOptionalInput(
        map['policyArn'],
        pulumi.decodeString,
      ),
    );
  }
}
