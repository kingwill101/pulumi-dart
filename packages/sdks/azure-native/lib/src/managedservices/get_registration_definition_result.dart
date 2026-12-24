// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_response.dart';
import 'registration_definition_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRegistrationDefinition.
class const GetRegistrationDefinitionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The fully qualified path of the registration definition.
  final String? id,

  /// The name of the registration definition.
  final String? name,

  /// The details for the Managed Services offer’s plan in Azure Marketplace.
  final PlanResponse? plan,

  /// The properties of a registration definition.
  final RegistrationDefinitionPropertiesResponse? properties,

  /// The metadata for the registration assignment resource.
  final SystemDataResponse? systemData,

  /// The type of the Azure resource (Microsoft.ManagedServices/registrationDefinitions).
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'plan': ?plan?.toMap(),
      'properties': ?properties?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      plan: pulumi.decodeNullableObject(map['plan'], PlanResponse.fromMap),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        RegistrationDefinitionPropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
