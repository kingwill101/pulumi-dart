// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_virtual_appliance_connection_properties_response.dart';

/// Result data returned by getNetworkVirtualApplianceConnection.
class const GetNetworkVirtualApplianceConnectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource ID.
  final String? id,

  /// The name of the resource.
  final String? name,

  /// Properties of the express route connection.
  final NetworkVirtualApplianceConnectionPropertiesResponse? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties?.toMap(),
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
        NetworkVirtualApplianceConnectionPropertiesResponse.fromMap,
      ),
    );
  }
}
