// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iot_policy_attachment_policy_attachment_args_doc}
/// The set of arguments for PolicyAttachment.
/// {@endtemplate}
/// {@macro pulumi_iot_policy_attachment_policy_attachment_args_doc}
class const PolicyAttachmentArgs({
  /// The name of the policy to attach.
  required final pulumi.Input<dynamic> policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The identity to which the policy is attached.
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy': policy,
      'region': ?region,
      'target': target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeInput(map['policy'], (value) => value),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
