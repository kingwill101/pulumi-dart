// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ssoadmin_get_application_assignments_get_application_assignments_args_doc}
/// Arguments for getApplicationAssignments.
/// {@endtemplate}
/// {@macro pulumi_ssoadmin_get_application_assignments_get_application_assignments_args_doc}
class const GetApplicationAssignmentsArgs({
  /// ARN of the application.
  required final pulumi.Input<String> applicationArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationArn': applicationArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationArn: pulumi.decodeInput(
        map['applicationArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
