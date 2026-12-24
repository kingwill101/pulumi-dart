// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ssoadmin_application_assignment_application_assignment_args_doc}
/// The set of arguments for ApplicationAssignment.
/// {@endtemplate}
/// {@macro pulumi_ssoadmin_application_assignment_application_assignment_args_doc}
class const ApplicationAssignmentArgs({
  /// ARN of the application.
  required final pulumi.Input<String> applicationArn,

  /// An identifier for an object in IAM Identity Center, such as a user or group.
  required final pulumi.Input<String> principalId,

  /// Entity type for which the assignment will be created. Valid values are `USER` or `GROUP`.
  required final pulumi.Input<String> principalType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationArn': applicationArn,
      'principalId': principalId,
      'principalType': principalType,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationArn: pulumi.decodeInput(
        map['applicationArn'],
        pulumi.decodeString,
      ),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      principalType: pulumi.decodeInput(
        map['principalType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
