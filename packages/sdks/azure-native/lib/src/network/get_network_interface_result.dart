// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'network_interface_dns_settings_response.dart';
import 'network_interface_ipconfiguration_response.dart';
import 'network_interface_tap_configuration_response.dart';
import 'network_security_group_response.dart';
import 'private_endpoint_response.dart';
import 'private_link_service_response.dart';
import 'sub_resource_response.dart';

/// Result data returned by getNetworkInterface.
class const GetNetworkInterfaceResult({
  /// Auxiliary mode of Network Interface resource.
  final String? auxiliaryMode,

  /// Auxiliary sku of Network Interface resource.
  final String? auxiliarySku,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Whether default outbound connectivity for nic was configured or not.
  final bool? defaultOutboundConnectivityEnabled,

  /// Indicates whether to disable tcp state tracking.
  final bool? disableTcpStateTracking,

  /// The DNS settings in network interface.
  final NetworkInterfaceDnsSettingsResponse? dnsSettings,

  /// A reference to the dscp configuration to which the network interface is linked.
  final SubResourceResponse? dscpConfiguration,

  /// If the network interface is configured for accelerated networking. Not applicable to VM sizes which require accelerated networking.
  final bool? enableAcceleratedNetworking,

  /// Indicates whether IP forwarding is enabled on this network interface.
  final bool? enableIPForwarding,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// The extended location of the network interface.
  final ExtendedLocationResponse? extendedLocation,

  /// A list of references to linked BareMetal resources.
  final List<String>? hostedWorkloads,

  /// Resource ID.
  final String? id,

  /// A list of IPConfigurations of the network interface.
  final List<NetworkInterfaceIPConfigurationResponse>? ipConfigurations,

  /// Resource location.
  final String? location,

  /// The MAC address of the network interface.
  final String? macAddress,

  /// Migration phase of Network Interface resource.
  final String? migrationPhase,

  /// Resource name.
  final String? name,

  /// The reference to the NetworkSecurityGroup resource.
  final NetworkSecurityGroupResponse? networkSecurityGroup,

  /// Type of Network Interface resource.
  final String? nicType,

  /// Whether this is a primary network interface on a virtual machine.
  final bool? primary,

  /// A reference to the private endpoint to which the network interface is linked.
  final PrivateEndpointResponse? privateEndpoint,

  /// Privatelinkservice of the network interface resource.
  final PrivateLinkServiceResponse? privateLinkService,

  /// The provisioning state of the network interface resource.
  final String? provisioningState,

  /// The resource GUID property of the network interface resource.
  final String? resourceGuid,

  /// Resource tags.
  final Map<String, String>? tags,

  /// A list of TapConfigurations of the network interface.
  final List<NetworkInterfaceTapConfigurationResponse>? tapConfigurations,

  /// Resource type.
  final String? type,

  /// The reference to a virtual machine.
  final SubResourceResponse? virtualMachine,

  /// Whether the virtual machine this nic is attached to supports encryption.
  final bool? vnetEncryptionSupported,

  /// WorkloadType of the NetworkInterface for BareMetal resources
  final String? workloadType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auxiliaryMode': ?auxiliaryMode,
      'auxiliarySku': ?auxiliarySku,
      'azureApiVersion': ?azureApiVersion,
      'defaultOutboundConnectivityEnabled': ?defaultOutboundConnectivityEnabled,
      'disableTcpStateTracking': ?disableTcpStateTracking,
      'dnsSettings': ?dnsSettings?.toMap(),
      'dscpConfiguration': ?dscpConfiguration?.toMap(),
      'enableAcceleratedNetworking': ?enableAcceleratedNetworking,
      'enableIPForwarding': ?enableIPForwarding,
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'hostedWorkloads': ?hostedWorkloads,
      'id': ?id,
      'ipConfigurations': ?switch (ipConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NetworkInterfaceIPConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'macAddress': ?macAddress,
      'migrationPhase': ?migrationPhase,
      'name': ?name,
      'networkSecurityGroup': ?networkSecurityGroup?.toMap(),
      'nicType': ?nicType,
      'primary': ?primary,
      'privateEndpoint': ?privateEndpoint?.toMap(),
      'privateLinkService': ?privateLinkService?.toMap(),
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'tags': ?tags,
      'tapConfigurations': ?switch (tapConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NetworkInterfaceTapConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
      'virtualMachine': ?virtualMachine?.toMap(),
      'vnetEncryptionSupported': ?vnetEncryptionSupported,
      'workloadType': ?workloadType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auxiliaryMode: pulumi.decodeOptional(
        map['auxiliaryMode'],
        pulumi.decodeString,
      ),
      auxiliarySku: pulumi.decodeOptional(
        map['auxiliarySku'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      defaultOutboundConnectivityEnabled: pulumi.decodeOptional(
        map['defaultOutboundConnectivityEnabled'],
        pulumi.decodeBool,
      ),
      disableTcpStateTracking: pulumi.decodeOptional(
        map['disableTcpStateTracking'],
        pulumi.decodeBool,
      ),
      dnsSettings: pulumi.decodeNullableObject(
        map['dnsSettings'],
        NetworkInterfaceDnsSettingsResponse.fromMap,
      ),
      dscpConfiguration: pulumi.decodeNullableObject(
        map['dscpConfiguration'],
        SubResourceResponse.fromMap,
      ),
      enableAcceleratedNetworking: pulumi.decodeOptional(
        map['enableAcceleratedNetworking'],
        pulumi.decodeBool,
      ),
      enableIPForwarding: pulumi.decodeOptional(
        map['enableIPForwarding'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      hostedWorkloads: pulumi.decodeOptional(
        map['hostedWorkloads'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptional(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceIPConfigurationResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      macAddress: pulumi.decodeOptional(map['macAddress'], pulumi.decodeString),
      migrationPhase: pulumi.decodeOptional(
        map['migrationPhase'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkSecurityGroup: pulumi.decodeNullableObject(
        map['networkSecurityGroup'],
        NetworkSecurityGroupResponse.fromMap,
      ),
      nicType: pulumi.decodeOptional(map['nicType'], pulumi.decodeString),
      primary: pulumi.decodeOptional(map['primary'], pulumi.decodeBool),
      privateEndpoint: pulumi.decodeNullableObject(
        map['privateEndpoint'],
        PrivateEndpointResponse.fromMap,
      ),
      privateLinkService: pulumi.decodeNullableObject(
        map['privateLinkService'],
        PrivateLinkServiceResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tapConfigurations: pulumi.decodeOptional(
        map['tapConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceTapConfigurationResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualMachine: pulumi.decodeNullableObject(
        map['virtualMachine'],
        SubResourceResponse.fromMap,
      ),
      vnetEncryptionSupported: pulumi.decodeOptional(
        map['vnetEncryptionSupported'],
        pulumi.decodeBool,
      ),
      workloadType: pulumi.decodeOptional(
        map['workloadType'],
        pulumi.decodeString,
      ),
    );
  }
}
