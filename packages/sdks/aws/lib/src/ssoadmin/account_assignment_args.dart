// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ssoadmin_account_assignment_account_assignment_args_doc}
/// The set of arguments for AccountAssignment.
/// {@endtemplate}
/// {@macro pulumi_ssoadmin_account_assignment_account_assignment_args_doc}
class const AccountAssignmentArgs({
  /// ARN of the SSO Instance.
  required final pulumi.Input<String> instanceArn,

  /// ARN of the Permission Set that the admin wants to grant the principal access to.
  required final pulumi.Input<String> permissionSetArn,

  /// An identifier for an object in SSO, such as a user or group. PrincipalIds are GUIDs (For example, `f81d4fae-7dec-11d0-a765-00a0c91e6bf6`).
  required final pulumi.Input<String> principalId,

  /// The entity type for which the assignment will be created. Valid values: `USER`, `GROUP`.
  required final pulumi.Input<String> principalType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// An AWS account identifier, typically a 10-12 digit string.
  required final pulumi.Input<String> targetId,

  /// The entity type for which the assignment will be created. Valid values: `AWS_ACCOUNT`.
  required final pulumi.Input<String> targetType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceArn': instanceArn,
      'permissionSetArn': permissionSetArn,
      'principalId': principalId,
      'principalType': principalType,
      'region': ?region,
      'targetId': targetId,
      'targetType': targetType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceArn: pulumi.decodeInput(map['instanceArn'], pulumi.decodeString),
      permissionSetArn: pulumi.decodeInput(
        map['permissionSetArn'],
        pulumi.decodeString,
      ),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      principalType: pulumi.decodeInput(
        map['principalType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targetId: pulumi.decodeInput(map['targetId'], pulumi.decodeString),
      targetType: pulumi.decodeInput(map['targetType'], pulumi.decodeString),
    );
  }
}
