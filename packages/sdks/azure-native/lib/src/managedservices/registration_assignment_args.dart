// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registration_assignment_properties.dart';

/// {@template pulumi_managedservices_registration_assignment_args_doc}
/// The set of arguments for RegistrationAssignment.
/// {@endtemplate}
/// {@macro pulumi_managedservices_registration_assignment_args_doc}
class const RegistrationAssignmentArgs({
  /// The properties of a registration assignment.
  final pulumi.Input<RegistrationAssignmentProperties?>? properties,

  /// The GUID of the registration assignment.
  final pulumi.Input<String?>? registrationAssignmentId,

  /// The scope of the resource.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            RegistrationAssignmentProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'registrationAssignmentId': ?registrationAssignmentId,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        RegistrationAssignmentProperties.fromMap,
      ),
      registrationAssignmentId: pulumi.decodeOptionalInput(
        map['registrationAssignmentId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
