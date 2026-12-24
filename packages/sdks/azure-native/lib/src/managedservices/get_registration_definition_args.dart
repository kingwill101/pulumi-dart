// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managedservices_get_registration_definition_args_doc}
/// Arguments for getRegistrationDefinition.
/// {@endtemplate}
/// {@macro pulumi_managedservices_get_registration_definition_args_doc}
class const GetRegistrationDefinitionArgs({
  /// The GUID of the registration definition.
  required final pulumi.Input<String> registrationDefinitionId,

  /// The scope of the resource.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'registrationDefinitionId': registrationDefinitionId,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      registrationDefinitionId: pulumi.decodeInput(
        map['registrationDefinitionId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
