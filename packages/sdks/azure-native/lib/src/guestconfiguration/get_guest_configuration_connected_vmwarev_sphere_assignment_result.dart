// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_configuration_assignment_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getGuestConfigurationConnectedVMwarevSphereAssignment.
class const GetGuestConfigurationConnectedVMwarevSphereAssignmentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// ARM resource id of the guest configuration assignment.
  final String? id,

  /// Region where the VM is located.
  final String? location,

  /// The guest configuration assignment name.
  final String? name,

  /// Properties of the Guest configuration assignment.
  final GuestConfigurationAssignmentPropertiesResponse? properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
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
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        GuestConfigurationAssignmentPropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
