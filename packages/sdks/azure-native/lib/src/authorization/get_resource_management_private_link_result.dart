// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_management_private_link_endpoint_connections_response.dart';

/// Result data returned by getResourceManagementPrivateLink.
class const GetResourceManagementPrivateLinkResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The rmplResourceID.
  final String? id,

  /// the region of the rmpl
  final String? location,

  /// The rmpl Name.
  final String? name,
  final ResourceManagementPrivateLinkEndpointConnectionsResponse? properties,

  /// The operation type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'properties': ?properties?.toMap(),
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
        ResourceManagementPrivateLinkEndpointConnectionsResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
