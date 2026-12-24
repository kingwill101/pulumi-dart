// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'network_interface_dns_settings_response.dart';
import 'network_interface_ipconfiguration_response_v3.dart';
import 'network_interface_tap_configuration_virtual_network_appliance_response.dart';
import 'network_security_group_response.dart';
import 'private_endpoint_virtual_network_appliance_response.dart';
import 'private_link_service_virtual_network_appliance_response.dart';
import 'sub_resource_response.dart';

/// A network interface in a resource group.
class const NetworkInterfaceVirtualNetworkApplianceResponse({
  /// Auxiliary mode of Network Interface resource.
  final pulumi.Input<String?>? auxiliaryMode,

  /// Auxiliary sku of Network Interface resource.
  final pulumi.Input<String?>? auxiliarySku,

  /// Whether default outbound connectivity for nic was configured or not.
  required final pulumi.Input<bool> defaultOutboundConnectivityEnabled,

  /// Indicates whether to disable tcp state tracking.
  final pulumi.Input<bool?>? disableTcpStateTracking,

  /// The DNS settings in network interface.
  final pulumi.Input<NetworkInterfaceDnsSettingsResponse?>? dnsSettings,

  /// A reference to the dscp configuration to which the network interface is linked.
  required final pulumi.Input<SubResourceResponse> dscpConfiguration,

  /// If the network interface is configured for accelerated networking. Not applicable to VM sizes which require accelerated networking.
  final pulumi.Input<bool?>? enableAcceleratedNetworking,

  /// Indicates whether IP forwarding is enabled on this network interface.
  final pulumi.Input<bool?>? enableIPForwarding,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// The extended location of the network interface.
  final pulumi.Input<ExtendedLocationResponse?>? extendedLocation,

  /// A list of references to linked BareMetal resources.
  required final pulumi.Input<List<String>> hostedWorkloads,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// A list of IPConfigurations of the network interface.
  final pulumi.Input<List<NetworkInterfaceIPConfigurationResponseV3>?>?
  ipConfigurations,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The MAC address of the network interface.
  required final pulumi.Input<String> macAddress,

  /// Migration phase of Network Interface resource.
  final pulumi.Input<String?>? migrationPhase,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// The reference to the NetworkSecurityGroup resource.
  final pulumi.Input<NetworkSecurityGroupResponse?>? networkSecurityGroup,

  /// Type of Network Interface resource.
  final pulumi.Input<String?>? nicType,

  /// Whether this is a primary network interface on a virtual machine.
  required final pulumi.Input<bool> primary,

  /// A reference to the private endpoint to which the network interface is linked.
  required final pulumi.Input<PrivateEndpointVirtualNetworkApplianceResponse>
  privateEndpoint,

  /// Privatelinkservice of the network interface resource.
  final pulumi.Input<PrivateLinkServiceVirtualNetworkApplianceResponse?>?
  privateLinkService,

  /// The provisioning state of the network interface resource.
  required final pulumi.Input<String> provisioningState,

  /// The resource GUID property of the network interface resource.
  required final pulumi.Input<String> resourceGuid,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A list of TapConfigurations of the network interface.
  required final pulumi.Input<
    List<NetworkInterfaceTapConfigurationVirtualNetworkApplianceResponse>
  >
  tapConfigurations,

  /// Resource type.
  required final pulumi.Input<String> type,

  /// The reference to a virtual machine.
  required final pulumi.Input<SubResourceResponse> virtualMachine,

  /// Whether the virtual machine this nic is attached to supports encryption.
  required final pulumi.Input<bool> vnetEncryptionSupported,

  /// WorkloadType of the NetworkInterface for BareMetal resources
  final pulumi.Input<String?>? workloadType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auxiliaryMode': ?auxiliaryMode,
      'auxiliarySku': ?auxiliarySku,
      'defaultOutboundConnectivityEnabled': defaultOutboundConnectivityEnabled,
      'disableTcpStateTracking': ?disableTcpStateTracking,
      'dnsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInterfaceDnsSettingsResponse,
            Map<String, dynamic>
          >(dnsSettings, (value) => value.toMap()),
      'dscpConfiguration':
          pulumi.Input.mapInputValue<SubResourceResponse, Map<String, dynamic>>(
            dscpConfiguration,
            (value) => value.toMap(),
          ),
      'enableAcceleratedNetworking': ?enableAcceleratedNetworking,
      'enableIPForwarding': ?enableIPForwarding,
      'etag': etag,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocationResponse,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'hostedWorkloads': hostedWorkloads,
      'id': ?id,
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterfaceIPConfigurationResponseV3>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceIPConfigurationResponseV3,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'macAddress': macAddress,
      'migrationPhase': ?migrationPhase,
      'name': name,
      'networkSecurityGroup':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkSecurityGroupResponse,
            Map<String, dynamic>
          >(networkSecurityGroup, (value) => value.toMap()),
      'nicType': ?nicType,
      'primary': primary,
      'privateEndpoint':
          pulumi.Input.mapInputValue<
            PrivateEndpointVirtualNetworkApplianceResponse,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'privateLinkService':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkServiceVirtualNetworkApplianceResponse,
            Map<String, dynamic>
          >(privateLinkService, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'resourceGuid': resourceGuid,
      'tags': ?tags,
      'tapConfigurations':
          pulumi.Input.mapInputValue<
            List<
              NetworkInterfaceTapConfigurationVirtualNetworkApplianceResponse
            >,
            List<Map<String, dynamic>>
          >(
            tapConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceTapConfigurationVirtualNetworkApplianceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
      'virtualMachine':
          pulumi.Input.mapInputValue<SubResourceResponse, Map<String, dynamic>>(
            virtualMachine,
            (value) => value.toMap(),
          ),
      'vnetEncryptionSupported': vnetEncryptionSupported,
      'workloadType': ?workloadType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auxiliaryMode: pulumi.decodeOptionalInput(
        map['auxiliaryMode'],
        pulumi.decodeString,
      ),
      auxiliarySku: pulumi.decodeOptionalInput(
        map['auxiliarySku'],
        pulumi.decodeString,
      ),
      defaultOutboundConnectivityEnabled: pulumi.decodeInput(
        map['defaultOutboundConnectivityEnabled'],
        pulumi.decodeBool,
      ),
      disableTcpStateTracking: pulumi.decodeOptionalInput(
        map['disableTcpStateTracking'],
        pulumi.decodeBool,
      ),
      dnsSettings: pulumi.decodeOptionalObjectInput(
        map['dnsSettings'],
        NetworkInterfaceDnsSettingsResponse.fromMap,
      ),
      dscpConfiguration: pulumi.decodeObjectInput(
        map['dscpConfiguration'],
        SubResourceResponse.fromMap,
      ),
      enableAcceleratedNetworking: pulumi.decodeOptionalInput(
        map['enableAcceleratedNetworking'],
        pulumi.decodeBool,
      ),
      enableIPForwarding: pulumi.decodeOptionalInput(
        map['enableIPForwarding'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      hostedWorkloads: pulumi.decodeInput(
        map['hostedWorkloads'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceIPConfigurationResponseV3.fromMap,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      macAddress: pulumi.decodeInput(map['macAddress'], pulumi.decodeString),
      migrationPhase: pulumi.decodeOptionalInput(
        map['migrationPhase'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkSecurityGroup: pulumi.decodeOptionalObjectInput(
        map['networkSecurityGroup'],
        NetworkSecurityGroupResponse.fromMap,
      ),
      nicType: pulumi.decodeOptionalInput(map['nicType'], pulumi.decodeString),
      primary: pulumi.decodeInput(map['primary'], pulumi.decodeBool),
      privateEndpoint: pulumi.decodeObjectInput(
        map['privateEndpoint'],
        PrivateEndpointVirtualNetworkApplianceResponse.fromMap,
      ),
      privateLinkService: pulumi.decodeOptionalObjectInput(
        map['privateLinkService'],
        PrivateLinkServiceVirtualNetworkApplianceResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tapConfigurations: pulumi.decodeInput(
        map['tapConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceTapConfigurationVirtualNetworkApplianceResponse
              .fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      virtualMachine: pulumi.decodeObjectInput(
        map['virtualMachine'],
        SubResourceResponse.fromMap,
      ),
      vnetEncryptionSupported: pulumi.decodeInput(
        map['vnetEncryptionSupported'],
        pulumi.decodeBool,
      ),
      workloadType: pulumi.decodeOptionalInput(
        map['workloadType'],
        pulumi.decodeString,
      ),
    );
  }
}
