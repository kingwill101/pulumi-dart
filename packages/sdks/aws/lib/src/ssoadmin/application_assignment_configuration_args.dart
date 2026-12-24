// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ssoadmin_application_assignment_configuration_application_assignment_configuration_args_doc}
/// The set of arguments for ApplicationAssignmentConfiguration.
/// {@endtemplate}
/// {@macro pulumi_ssoadmin_application_assignment_configuration_application_assignment_configuration_args_doc}
class const ApplicationAssignmentConfigurationArgs({
  /// ARN of the application.
  required final pulumi.Input<String> applicationArn,

  /// Indicates whether users must have an explicit assignment to access the application. If `false`, all users have access to the application.
  required final pulumi.Input<bool> assignmentRequired,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationArn': applicationArn,
      'assignmentRequired': assignmentRequired,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationArn: pulumi.decodeInput(
        map['applicationArn'],
        pulumi.decodeString,
      ),
      assignmentRequired: pulumi.decodeInput(
        map['assignmentRequired'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
