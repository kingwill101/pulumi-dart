// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan.dart';
import 'registration_definition_properties.dart';

/// {@template pulumi_managedservices_registration_definition_args_doc}
/// The set of arguments for RegistrationDefinition.
/// {@endtemplate}
/// {@macro pulumi_managedservices_registration_definition_args_doc}
class const RegistrationDefinitionArgs({
  /// The details for the Managed Services offer’s plan in Azure Marketplace.
  final pulumi.Input<Plan?>? plan,

  /// The properties of a registration definition.
  final pulumi.Input<RegistrationDefinitionProperties?>? properties,

  /// The GUID of the registration definition.
  final pulumi.Input<String?>? registrationDefinitionId,

  /// The scope of the resource.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'plan': ?pulumi.Input.mapOptionalInputValue<Plan, Map<String, dynamic>>(
        plan,
        (value) => value.toMap(),
      ),
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            RegistrationDefinitionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'registrationDefinitionId': ?registrationDefinitionId,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      plan: pulumi.decodeOptionalObjectInput(map['plan'], Plan.fromMap),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        RegistrationDefinitionProperties.fromMap,
      ),
      registrationDefinitionId: pulumi.decodeOptionalInput(
        map['registrationDefinitionId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
