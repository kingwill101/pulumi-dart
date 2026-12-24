// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_service.dart';
import 'subnet.dart';

/// {@template pulumi_network_interface_endpoint_args_doc}
/// The set of arguments for InterfaceEndpoint.
/// {@endtemplate}
/// {@macro pulumi_network_interface_endpoint_args_doc}
class const InterfaceEndpointArgs({
  /// A reference to the service being brought into the virtual network.
  final pulumi.Input<EndpointService?>? endpointService,

  /// A first-party service's FQDN that is mapped to the private IP allocated via this interface endpoint.
  final pulumi.Input<String?>? fqdn,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the interface endpoint.
  final pulumi.Input<String?>? interfaceEndpointName,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the subnet from which the private IP will be allocated.
  final pulumi.Input<Subnet?>? subnet,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointService':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointService,
            Map<String, dynamic>
          >(endpointService, (value) => value.toMap()),
      'fqdn': ?fqdn,
      'id': ?id,
      'interfaceEndpointName': ?interfaceEndpointName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<Subnet, Map<String, dynamic>>(
            subnet,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointService: pulumi.decodeOptionalObjectInput(
        map['endpointService'],
        EndpointService.fromMap,
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      interfaceEndpointName: pulumi.decodeOptionalInput(
        map['interfaceEndpointName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeOptionalObjectInput(map['subnet'], Subnet.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
