// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_security_group_response.dart';
import 'custom_dns_config_properties_format_response.dart';
import 'extended_location_response.dart';
import 'network_interface_response.dart';
import 'private_endpoint_ipconfiguration_response.dart';
import 'private_link_service_connection_response.dart';
import 'subnet_response.dart';

/// Result data returned by getPrivateEndpoint.
class const GetPrivateEndpointResult({
  /// Application security groups in which the private endpoint IP configuration is included.
  final List<ApplicationSecurityGroupResponse>? applicationSecurityGroups,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// An array of custom dns configurations.
  final List<CustomDnsConfigPropertiesFormatResponse>? customDnsConfigs,

  /// The custom name of the network interface attached to the private endpoint.
  final String? customNetworkInterfaceName,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// The extended location of the load balancer.
  final ExtendedLocationResponse? extendedLocation,

  /// Resource ID.
  final String? id,

  /// A list of IP configurations of the private endpoint. This will be used to map to the First Party Service's endpoints.
  final List<PrivateEndpointIPConfigurationResponse>? ipConfigurations,

  /// Resource location.
  final String? location,

  /// A grouping of information about the connection to the remote resource. Used when the network admin does not have access to approve connections to the remote resource.
  final List<PrivateLinkServiceConnectionResponse>?
  manualPrivateLinkServiceConnections,

  /// Resource name.
  final String? name,

  /// An array of references to the network interfaces created for this private endpoint.
  final List<NetworkInterfaceResponse>? networkInterfaces,

  /// A grouping of information about the connection to the remote resource.
  final List<PrivateLinkServiceConnectionResponse>?
  privateLinkServiceConnections,

  /// The provisioning state of the private endpoint resource.
  final String? provisioningState,

  /// The ID of the subnet from which the private IP will be allocated.
  final SubnetResponse? subnet,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationSecurityGroups': ?switch (applicationSecurityGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationSecurityGroupResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'customDnsConfigs': ?switch (customDnsConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CustomDnsConfigPropertiesFormatResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'customNetworkInterfaceName': ?customNetworkInterfaceName,
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'ipConfigurations': ?switch (ipConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointIPConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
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
      'networkInterfaces': ?switch (networkInterfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NetworkInterfaceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'privateLinkServiceConnections': ?switch (privateLinkServiceConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateLinkServiceConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'subnet': ?subnet?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationSecurityGroups: pulumi.decodeOptional(
        map['applicationSecurityGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationSecurityGroupResponse.fromMap,
        ),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      customDnsConfigs: pulumi.decodeOptional(
        map['customDnsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomDnsConfigPropertiesFormatResponse.fromMap,
        ),
      ),
      customNetworkInterfaceName: pulumi.decodeOptional(
        map['customNetworkInterfaceName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptional(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointIPConfigurationResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      manualPrivateLinkServiceConnections: pulumi.decodeOptional(
        map['manualPrivateLinkServiceConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateLinkServiceConnectionResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptional(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceResponse.fromMap),
      ),
      privateLinkServiceConnections: pulumi.decodeOptional(
        map['privateLinkServiceConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateLinkServiceConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeNullableObject(
        map['subnet'],
        SubnetResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
