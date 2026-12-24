// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_principal_application_assignments_application_assignment.dart';

/// {@template pulumi_ssoadmin_get_principal_application_assignments_get_principal_application_assignments_args_doc}
/// Arguments for getPrincipalApplicationAssignments.
/// {@endtemplate}
/// {@macro pulumi_ssoadmin_get_principal_application_assignments_get_principal_application_assignments_args_doc}
class const GetPrincipalApplicationAssignmentsArgs({
  /// List of principals assigned to the application. See the `applicationAssignments` attribute reference below.
  final pulumi.Input<
    List<GetPrincipalApplicationAssignmentsApplicationAssignment>?
  >?
  applicationAssignments,

  /// ARN of the instance of IAM Identity Center.
  required final pulumi.Input<String> instanceArn,

  /// An identifier for an object in IAM Identity Center, such as a user or group.
  required final pulumi.Input<String> principalId,

  /// Entity type for which the assignment will be created. Valid values are `USER` or `GROUP`.
  required final pulumi.Input<String> principalType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationAssignments':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetPrincipalApplicationAssignmentsApplicationAssignment>,
            List<Map<String, dynamic>>
          >(
            applicationAssignments,
            (value) =>
                pulumi.Input.encodeList<
                  GetPrincipalApplicationAssignmentsApplicationAssignment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceArn': instanceArn,
      'principalId': principalId,
      'principalType': principalType,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationAssignments: pulumi.decodeOptionalInput(
        map['applicationAssignments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPrincipalApplicationAssignmentsApplicationAssignment.fromMap,
        ),
      ),
      instanceArn: pulumi.decodeInput(map['instanceArn'], pulumi.decodeString),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      principalType: pulumi.decodeInput(
        map['principalType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
