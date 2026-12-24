// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'frontend_ipconfiguration_response.dart';
import 'network_interface_response.dart';
import 'private_endpoint_connection_response.dart';
import 'private_link_service_ip_configuration_response.dart';
import 'private_link_service_properties_response_auto_approval.dart';
import 'private_link_service_properties_response_visibility.dart';

/// Result data returned by getPrivateLinkService.
class const GetPrivateLinkServiceResult({
  /// The alias of the private link service.
  final String? alias,

  /// The auto-approval list of the private link service.
  final PrivateLinkServicePropertiesResponseAutoApproval? autoApproval,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The destination IP address of the private link service.
  final String? destinationIPAddress,

  /// Whether the private link service is enabled for proxy protocol or not.
  final bool? enableProxyProtocol,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// The extended location of the load balancer.
  final ExtendedLocationResponse? extendedLocation,

  /// The list of Fqdn.
  final List<String>? fqdns,

  /// Resource ID.
  final String? id,

  /// An array of private link service IP configurations.
  final List<PrivateLinkServiceIpConfigurationResponse>? ipConfigurations,

  /// An array of references to the load balancer IP configurations.
  final List<FrontendIPConfigurationResponse>?
  loadBalancerFrontendIpConfigurations,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// An array of references to the network interfaces created for this private link service.
  final List<NetworkInterfaceResponse>? networkInterfaces,

  /// An array of list about connections to the private endpoint.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections,

  /// The provisioning state of the private link service resource.
  final String? provisioningState,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,

  /// The visibility list of the private link service.
  final PrivateLinkServicePropertiesResponseVisibility? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'autoApproval': ?autoApproval?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'destinationIPAddress': ?destinationIPAddress,
      'enableProxyProtocol': ?enableProxyProtocol,
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'fqdns': ?fqdns,
      'id': ?id,
      'ipConfigurations': ?switch (ipConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateLinkServiceIpConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'loadBalancerFrontendIpConfigurations':
          ?switch (loadBalancerFrontendIpConfigurations) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                FrontendIPConfigurationResponse,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'location': ?location,
      'name': ?name,
      'networkInterfaces': ?switch (networkInterfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NetworkInterfaceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'tags': ?tags,
      'type': ?type,
      'visibility': ?visibility?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptional(map['alias'], pulumi.decodeString),
      autoApproval: pulumi.decodeNullableObject(
        map['autoApproval'],
        PrivateLinkServicePropertiesResponseAutoApproval.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      destinationIPAddress: pulumi.decodeOptional(
        map['destinationIPAddress'],
        pulumi.decodeString,
      ),
      enableProxyProtocol: pulumi.decodeOptional(
        map['enableProxyProtocol'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      fqdns: pulumi.decodeOptional(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptional(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateLinkServiceIpConfigurationResponse.fromMap,
        ),
      ),
      loadBalancerFrontendIpConfigurations: pulumi.decodeOptional(
        map['loadBalancerFrontendIpConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontendIPConfigurationResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptional(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceResponse.fromMap),
      ),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      visibility: pulumi.decodeNullableObject(
        map['visibility'],
        PrivateLinkServicePropertiesResponseVisibility.fromMap,
      ),
    );
  }
}
