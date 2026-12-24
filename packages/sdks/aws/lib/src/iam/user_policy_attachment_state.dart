// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering UserPolicyAttachment resources.
class const UserPolicyAttachmentState({
  /// The ARN of the policy you want to apply
  final pulumi.Input<String?>? policyArn,

  /// The user the policy should be applied to
  final pulumi.Input<dynamic>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policyArn': ?policyArn, 'user': ?user};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyArn: pulumi.decodeOptionalInput(
        map['policyArn'],
        pulumi.decodeString,
      ),
      user: pulumi.decodeOptionalInput(map['user'], (value) => value),
    );
  }
}
