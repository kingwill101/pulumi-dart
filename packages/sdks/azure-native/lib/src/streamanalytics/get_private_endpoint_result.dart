// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_link_service_connection_response.dart';

/// Result data returned by getPrivateEndpoint.
class const GetPrivateEndpointResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The date when this private endpoint was created.
  final String? createdDate,

  /// Unique opaque string (generally a GUID) that represents the metadata state of the resource (private endpoint) and changes whenever the resource is updated. Required on PUT (CreateOrUpdate) requests.
  final String? etag,

  /// Fully qualified resource Id for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// A list of connections to the remote resource. Immutable after it is set.
  final List<PrivateLinkServiceConnectionResponse>?
  manualPrivateLinkServiceConnections,

  /// The name of the resource
  final String? name,

  /// The type of the resource. Ex- Microsoft.Compute/virtualMachines or Microsoft.Storage/storageAccounts.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdDate': ?createdDate,
      'etag': ?etag,
      'id': ?id,
      'manualPrivateLinkServiceConnections':
          ?switch (manualPrivateLinkServiceConnections) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                PrivateLinkServiceConnectionResponse,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      manualPrivateLinkServiceConnections: pulumi.decodeOptional(
        map['manualPrivateLinkServiceConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateLinkServiceConnectionResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
