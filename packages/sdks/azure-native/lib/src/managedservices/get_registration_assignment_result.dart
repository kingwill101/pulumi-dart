// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registration_assignment_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRegistrationAssignment.
class const GetRegistrationAssignmentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The fully qualified path of the registration assignment.
  final String? id,

  /// The name of the registration assignment.
  final String? name,

  /// The properties of a registration assignment.
  final RegistrationAssignmentPropertiesResponse? properties,

  /// The metadata for the registration assignment resource.
  final SystemDataResponse? systemData,

  /// The type of the Azure resource (Microsoft.ManagedServices/registrationAssignments).
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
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
      properties: pulumi.decodeNullableObject(
        map['properties'],
        RegistrationAssignmentPropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
