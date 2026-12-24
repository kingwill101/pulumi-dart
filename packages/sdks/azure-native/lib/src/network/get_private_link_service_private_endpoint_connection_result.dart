// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_response.dart';
import 'private_link_service_connection_state_response.dart';

/// Result data returned by getPrivateLinkServicePrivateEndpointConnection.
class const GetPrivateLinkServicePrivateEndpointConnectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// The consumer link id.
  final String? linkIdentifier,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final String? name,

  /// The resource of private end point.
  final PrivateEndpointResponse? privateEndpoint,

  /// The location of the private endpoint.
  final String? privateEndpointLocation,

  /// A collection of information about the state of the connection between service consumer and provider.
  final PrivateLinkServiceConnectionStateResponse?
  privateLinkServiceConnectionState,

  /// The provisioning state of the private endpoint connection resource.
  final String? provisioningState,

  /// The resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'linkIdentifier': ?linkIdentifier,
      'name': ?name,
      'privateEndpoint': ?privateEndpoint?.toMap(),
      'privateEndpointLocation': ?privateEndpointLocation,
      'privateLinkServiceConnectionState': ?privateLinkServiceConnectionState
          ?.toMap(),
      'provisioningState': ?provisioningState,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      linkIdentifier: pulumi.decodeOptional(
        map['linkIdentifier'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpoint: pulumi.decodeNullableObject(
        map['privateEndpoint'],
        PrivateEndpointResponse.fromMap,
      ),
      privateEndpointLocation: pulumi.decodeOptional(
        map['privateEndpointLocation'],
        pulumi.decodeString,
      ),
      privateLinkServiceConnectionState: pulumi.decodeNullableObject(
        map['privateLinkServiceConnectionState'],
        PrivateLinkServiceConnectionStateResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
