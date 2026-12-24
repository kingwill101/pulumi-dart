// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_service_response.dart';
import 'network_interface_response.dart';
import 'subnet_interface_endpoint_response.dart';

/// Interface endpoint resource.
class const InterfaceEndpointResponse({
  /// A reference to the service being brought into the virtual network.
  final pulumi.Input<EndpointServiceResponse?>? endpointService,

  /// Gets a unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? etag,

  /// A first-party service's FQDN that is mapped to the private IP allocated via this interface endpoint.
  final pulumi.Input<String?>? fqdn,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// Gets an array of references to the network interfaces created for this interface endpoint.
  required final pulumi.Input<List<NetworkInterfaceResponse>> networkInterfaces,

  /// A read-only property that identifies who created this interface endpoint.
  required final pulumi.Input<String> owner,

  /// The provisioning state of the interface endpoint. Possible values are: 'Updating', 'Deleting', and 'Failed'.
  required final pulumi.Input<String> provisioningState,

  /// The ID of the subnet from which the private IP will be allocated.
  final pulumi.Input<SubnetInterfaceEndpointResponse?>? subnet,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointService':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointServiceResponse,
            Map<String, dynamic>
          >(endpointService, (value) => value.toMap()),
      'etag': ?etag,
      'fqdn': ?fqdn,
      'id': ?id,
      'location': ?location,
      'name': name,
      'networkInterfaces':
          pulumi.Input.mapInputValue<
            List<NetworkInterfaceResponse>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'owner': owner,
      'provisioningState': provisioningState,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubnetInterfaceEndpointResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
      'tags': ?tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointService: pulumi.decodeOptionalObjectInput(
        map['endpointService'],
        EndpointServiceResponse.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeInput(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceResponse.fromMap),
      ),
      owner: pulumi.decodeInput(map['owner'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubnetInterfaceEndpointResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
