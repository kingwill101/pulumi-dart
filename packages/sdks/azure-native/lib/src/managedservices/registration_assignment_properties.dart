// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of the registration assignment.
class const RegistrationAssignmentProperties({
  /// The fully qualified path of the registration definition.
  required final pulumi.Input<String> registrationDefinitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'registrationDefinitionId': registrationDefinitionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      registrationDefinitionId: pulumi.decodeInput(
        map['registrationDefinitionId'],
        pulumi.decodeString,
      ),
    );
  }
}
