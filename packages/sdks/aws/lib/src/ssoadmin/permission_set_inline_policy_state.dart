// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PermissionSetInlinePolicy resources.
class const PermissionSetInlinePolicyState({
  /// The IAM inline policy to attach to a Permission Set.
  final pulumi.Input<String?>? inlinePolicy,

  /// ARN of the SSO Instance under which the operation will be executed.
  final pulumi.Input<String?>? instanceArn,

  /// ARN of the Permission Set.
  final pulumi.Input<String?>? permissionSetArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inlinePolicy': ?inlinePolicy,
      'instanceArn': ?instanceArn,
      'permissionSetArn': ?permissionSetArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inlinePolicy: pulumi.decodeOptionalInput(
        map['inlinePolicy'],
        pulumi.decodeString,
      ),
      instanceArn: pulumi.decodeOptionalInput(
        map['instanceArn'],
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
