// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_ip_configuration.dart';
import 'endpoint_private_dns_zone_group.dart';
import 'endpoint_private_service_connection.dart';

/// {@template pulumi_privatelink_endpoint_endpoint_args_doc}
/// The set of arguments for Endpoint.
/// {@endtemplate}
/// {@macro pulumi_privatelink_endpoint_endpoint_args_doc}
class const EndpointArgs({
  /// The custom name of the network interface attached to the private endpoint. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? customNetworkInterfaceName,

  /// Specifies the Edge Zone within the Azure Region where this Private Endpoint should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? edgeZone,

  /// One or more `ipConfiguration` blocks as defined below. This allows a static IP address to be set for this Private Endpoint, otherwise an address is dynamically allocated from the Subnet.
  final pulumi.Input<List<EndpointIpConfiguration>?>? ipConfigurations,

  /// The supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the Name of the Private Endpoint. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `privateDnsZoneGroup` block as defined below.
  final pulumi.Input<EndpointPrivateDnsZoneGroup?>? privateDnsZoneGroup,

  /// A `privateServiceConnection` block as defined below.
  required final pulumi.Input<EndpointPrivateServiceConnection>
  privateServiceConnection,

  /// Specifies the Name of the Resource Group within which the Private Endpoint should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the Subnet from which Private IP Addresses will be allocated for this Private Endpoint. Changing this forces a new resource to be created.
  required final pulumi.Input<String> subnetId,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customNetworkInterfaceName': ?customNetworkInterfaceName,
      'edgeZone': ?edgeZone,
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': ?name,
      'privateDnsZoneGroup':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointPrivateDnsZoneGroup,
            Map<String, dynamic>
          >(privateDnsZoneGroup, (value) => value.toMap()),
      'privateServiceConnection':
          pulumi.Input.mapInputValue<
            EndpointPrivateServiceConnection,
            Map<String, dynamic>
          >(privateServiceConnection, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'subnetId': subnetId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customNetworkInterfaceName: pulumi.decodeOptionalInput(
        map['customNetworkInterfaceName'],
        pulumi.decodeString,
      ),
      edgeZone: pulumi.decodeOptionalInput(
        map['edgeZone'],
        pulumi.decodeString,
      ),
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, EndpointIpConfiguration.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateDnsZoneGroup: pulumi.decodeOptionalObjectInput(
        map['privateDnsZoneGroup'],
        EndpointPrivateDnsZoneGroup.fromMap,
      ),
      privateServiceConnection: pulumi.decodeObjectInput(
        map['privateServiceConnection'],
        EndpointPrivateServiceConnection.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
