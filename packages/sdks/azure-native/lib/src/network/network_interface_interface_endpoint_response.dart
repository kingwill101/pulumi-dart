// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interface_endpoint_response.dart';
import 'network_interface_dns_settings_interface_endpoint_response.dart';
import 'network_interface_ipconfiguration_response_v1.dart';
import 'network_interface_tap_configuration_response_v1.dart';
import 'network_security_group_interface_endpoint_response.dart';
import 'sub_resource_response.dart';

/// A network interface in a resource group.
class const NetworkInterfaceInterfaceEndpointResponse({
  /// The DNS settings in network interface.
  final pulumi.Input<NetworkInterfaceDnsSettingsInterfaceEndpointResponse?>?
  dnsSettings,

  /// If the network interface is accelerated networking enabled.
  final pulumi.Input<bool?>? enableAcceleratedNetworking,

  /// Indicates whether IP forwarding is enabled on this network interface.
  final pulumi.Input<bool?>? enableIPForwarding,

  /// A unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? etag,

  /// A list of references to linked BareMetal resources
  required final pulumi.Input<List<String>> hostedWorkloads,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// A reference to the interface endpoint to which the network interface is linked.
  required final pulumi.Input<InterfaceEndpointResponse> interfaceEndpoint,

  /// A list of IPConfigurations of the network interface.
  final pulumi.Input<List<NetworkInterfaceIPConfigurationResponseV1>?>?
  ipConfigurations,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The MAC address of the network interface.
  final pulumi.Input<String?>? macAddress,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// The reference of the NetworkSecurityGroup resource.
  final pulumi.Input<NetworkSecurityGroupInterfaceEndpointResponse?>?
  networkSecurityGroup,

  /// Gets whether this is a primary network interface on a virtual machine.
  final pulumi.Input<bool?>? primary,

  /// The provisioning state of the public IP resource. Possible values are: 'Updating', 'Deleting', and 'Failed'.
  final pulumi.Input<String?>? provisioningState,

  /// The resource GUID property of the network interface resource.
  final pulumi.Input<String?>? resourceGuid,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A list of TapConfigurations of the network interface.
  final pulumi.Input<List<NetworkInterfaceTapConfigurationResponseV1>?>?
  tapConfigurations,

  /// Resource type.
  required final pulumi.Input<String> type,

  /// The reference of a virtual machine.
  required final pulumi.Input<SubResourceResponse> virtualMachine,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInterfaceDnsSettingsInterfaceEndpointResponse,
            Map<String, dynamic>
          >(dnsSettings, (value) => value.toMap()),
      'enableAcceleratedNetworking': ?enableAcceleratedNetworking,
      'enableIPForwarding': ?enableIPForwarding,
      'etag': ?etag,
      'hostedWorkloads': hostedWorkloads,
      'id': ?id,
      'interfaceEndpoint':
          pulumi.Input.mapInputValue<
            InterfaceEndpointResponse,
            Map<String, dynamic>
          >(interfaceEndpoint, (value) => value.toMap()),
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterfaceIPConfigurationResponseV1>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceIPConfigurationResponseV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'macAddress': ?macAddress,
      'name': name,
      'networkSecurityGroup':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkSecurityGroupInterfaceEndpointResponse,
            Map<String, dynamic>
          >(networkSecurityGroup, (value) => value.toMap()),
      'primary': ?primary,
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'tags': ?tags,
      'tapConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterfaceTapConfigurationResponseV1>,
            List<Map<String, dynamic>>
          >(
            tapConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceTapConfigurationResponseV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
      'virtualMachine':
          pulumi.Input.mapInputValue<SubResourceResponse, Map<String, dynamic>>(
            virtualMachine,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsSettings: pulumi.decodeOptionalObjectInput(
        map['dnsSettings'],
        NetworkInterfaceDnsSettingsInterfaceEndpointResponse.fromMap,
      ),
      enableAcceleratedNetworking: pulumi.decodeOptionalInput(
        map['enableAcceleratedNetworking'],
        pulumi.decodeBool,
      ),
      enableIPForwarding: pulumi.decodeOptionalInput(
        map['enableIPForwarding'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      hostedWorkloads: pulumi.decodeInput(
        map['hostedWorkloads'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      interfaceEndpoint: pulumi.decodeObjectInput(
        map['interfaceEndpoint'],
        InterfaceEndpointResponse.fromMap,
      ),
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceIPConfigurationResponseV1.fromMap,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      macAddress: pulumi.decodeOptionalInput(
        map['macAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkSecurityGroup: pulumi.decodeOptionalObjectInput(
        map['networkSecurityGroup'],
        NetworkSecurityGroupInterfaceEndpointResponse.fromMap,
      ),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptionalInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tapConfigurations: pulumi.decodeOptionalInput(
        map['tapConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceTapConfigurationResponseV1.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      virtualMachine: pulumi.decodeObjectInput(
        map['virtualMachine'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
