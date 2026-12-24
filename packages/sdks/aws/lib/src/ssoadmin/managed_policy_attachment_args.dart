// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ssoadmin_managed_policy_attachment_managed_policy_attachment_args_doc}
/// The set of arguments for ManagedPolicyAttachment.
/// {@endtemplate}
/// {@macro pulumi_ssoadmin_managed_policy_attachment_managed_policy_attachment_args_doc}
class const ManagedPolicyAttachmentArgs({
  /// ARN of the SSO Instance under which the operation will be executed.
  required final pulumi.Input<String> instanceArn,

  /// IAM managed policy ARN to be attached to the Permission Set.
  required final pulumi.Input<String> managedPolicyArn,

  /// ARN of the Permission Set.
  required final pulumi.Input<String> permissionSetArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceArn': instanceArn,
      'managedPolicyArn': managedPolicyArn,
      'permissionSetArn': permissionSetArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceArn: pulumi.decodeInput(map['instanceArn'], pulumi.decodeString),
      managedPolicyArn: pulumi.decodeInput(
        map['managedPolicyArn'],
        pulumi.decodeString,
      ),
      permissionSetArn: pulumi.decodeInput(
        map['permissionSetArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
