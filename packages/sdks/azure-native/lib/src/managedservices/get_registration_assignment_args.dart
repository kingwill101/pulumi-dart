// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managedservices_get_registration_assignment_args_doc}
/// Arguments for getRegistrationAssignment.
/// {@endtemplate}
/// {@macro pulumi_managedservices_get_registration_assignment_args_doc}
class const GetRegistrationAssignmentArgs({
  /// The flag indicating whether to return the registration definition details along with the registration assignment details.
  final pulumi.Input<bool?>? expandRegistrationDefinition,

  /// The GUID of the registration assignment.
  required final pulumi.Input<String> registrationAssignmentId,

  /// The scope of the resource.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expandRegistrationDefinition': ?expandRegistrationDefinition,
      'registrationAssignmentId': registrationAssignmentId,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expandRegistrationDefinition: pulumi.decodeOptionalInput(
        map['expandRegistrationDefinition'],
        pulumi.decodeBool,
      ),
      registrationAssignmentId: pulumi.decodeInput(
        map['registrationAssignmentId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
