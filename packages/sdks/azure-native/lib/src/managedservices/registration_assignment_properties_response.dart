// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registration_assignment_properties_response_registration_definition.dart';

/// The properties of the registration assignment.
class const RegistrationAssignmentPropertiesResponse({
  /// The current provisioning state of the registration assignment.
  required final pulumi.Input<String> provisioningState,

  /// The registration definition associated with the registration assignment.
  required final pulumi.Input<
    RegistrationAssignmentPropertiesResponseRegistrationDefinition
  >
  registrationDefinition,

  /// The fully qualified path of the registration definition.
  required final pulumi.Input<String> registrationDefinitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'registrationDefinition':
          pulumi.Input.mapInputValue<
            RegistrationAssignmentPropertiesResponseRegistrationDefinition,
            Map<String, dynamic>
          >(registrationDefinition, (value) => value.toMap()),
      'registrationDefinitionId': registrationDefinitionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      registrationDefinition: pulumi.decodeObjectInput(
        map['registrationDefinition'],
        RegistrationAssignmentPropertiesResponseRegistrationDefinition.fromMap,
      ),
      registrationDefinitionId: pulumi.decodeInput(
        map['registrationDefinitionId'],
        pulumi.decodeString,
      ),
    );
  }
}
