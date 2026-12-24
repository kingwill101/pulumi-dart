// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ManagedPolicyAttachment resources.
class const ManagedPolicyAttachmentState({
  /// ARN of the SSO Instance under which the operation will be executed.
  final pulumi.Input<String?>? instanceArn,

  /// IAM managed policy ARN to be attached to the Permission Set.
  final pulumi.Input<String?>? managedPolicyArn,

  /// The name of the IAM Managed Policy.
  final pulumi.Input<String?>? managedPolicyName,

  /// ARN of the Permission Set.
  final pulumi.Input<String?>? permissionSetArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceArn': ?instanceArn,
      'managedPolicyArn': ?managedPolicyArn,
      'managedPolicyName': ?managedPolicyName,
      'permissionSetArn': ?permissionSetArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceArn: pulumi.decodeOptionalInput(
        map['instanceArn'],
        pulumi.decodeString,
      ),
      managedPolicyArn: pulumi.decodeOptionalInput(
        map['managedPolicyArn'],
        pulumi.decodeString,
      ),
      managedPolicyName: pulumi.decodeOptionalInput(
        map['managedPolicyName'],
        pulumi.decodeString,
      ),
      permissionSetArn: pulumi.decodeOptionalInput(
        map['permissionSetArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
