// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_service_response.dart';
import 'network_interface_interface_endpoint_response.dart';
import 'subnet_interface_endpoint_response.dart';

/// Result data returned by getInterfaceEndpoint.
class const GetInterfaceEndpointResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A reference to the service being brought into the virtual network.
  final EndpointServiceResponse? endpointService,

  /// Gets a unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// A first-party service's FQDN that is mapped to the private IP allocated via this interface endpoint.
  final String? fqdn,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// Gets an array of references to the network interfaces created for this interface endpoint.
  final List<NetworkInterfaceInterfaceEndpointResponse>? networkInterfaces,

  /// A read-only property that identifies who created this interface endpoint.
  final String? owner,

  /// The provisioning state of the interface endpoint. Possible values are: 'Updating', 'Deleting', and 'Failed'.
  final String? provisioningState,

  /// The ID of the subnet from which the private IP will be allocated.
  final SubnetInterfaceEndpointResponse? subnet,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'endpointService': ?endpointService?.toMap(),
      'etag': ?etag,
      'fqdn': ?fqdn,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'networkInterfaces': ?switch (networkInterfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NetworkInterfaceInterfaceEndpointResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'owner': ?owner,
      'provisioningState': ?provisioningState,
      'subnet': ?subnet?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      endpointService: pulumi.decodeNullableObject(
        map['endpointService'],
        EndpointServiceResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptional(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceInterfaceEndpointResponse.fromMap,
        ),
      ),
      owner: pulumi.decodeOptional(map['owner'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeNullableObject(
        map['subnet'],
        SubnetInterfaceEndpointResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
