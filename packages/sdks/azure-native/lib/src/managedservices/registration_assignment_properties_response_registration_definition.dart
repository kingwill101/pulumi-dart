// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_response.dart';
import 'registration_assignment_properties_response_properties.dart';
import 'system_data_response.dart';

/// The registration definition associated with the registration assignment.
class const RegistrationAssignmentPropertiesResponseRegistrationDefinition({
  /// The fully qualified path of the registration definition.
  required final pulumi.Input<String> id,

  /// The name of the registration definition.
  required final pulumi.Input<String> name,

  /// The details for the Managed Services offer’s plan in Azure Marketplace.
  final pulumi.Input<PlanResponse?>? plan,

  /// The properties of the registration definition associated with the registration assignment.
  final pulumi.Input<RegistrationAssignmentPropertiesResponseProperties?>?
  properties,

  /// The metadata for the registration definition resource.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// The type of the Azure resource (Microsoft.ManagedServices/registrationDefinitions).
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'plan':
          ?pulumi.Input.mapOptionalInputValue<
            PlanResponse,
            Map<String, dynamic>
          >(plan, (value) => value.toMap()),
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            RegistrationAssignmentPropertiesResponseProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      plan: pulumi.decodeOptionalObjectInput(map['plan'], PlanResponse.fromMap),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        RegistrationAssignmentPropertiesResponseProperties.fromMap,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
