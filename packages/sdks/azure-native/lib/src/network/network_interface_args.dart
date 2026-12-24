// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'network_interface_dns_settings.dart';
import 'network_interface_ipconfiguration.dart';
import 'network_security_group.dart';
import 'private_link_service.dart';

/// {@template pulumi_network_network_interface_args_doc}
/// The set of arguments for NetworkInterface.
/// {@endtemplate}
/// {@macro pulumi_network_network_interface_args_doc}
class const NetworkInterfaceArgs({
  /// Auxiliary mode of Network Interface resource.
  final pulumi.Input<dynamic>? auxiliaryMode,

  /// Auxiliary sku of Network Interface resource.
  final pulumi.Input<dynamic>? auxiliarySku,

  /// Indicates whether to disable tcp state tracking.
  final pulumi.Input<bool?>? disableTcpStateTracking,

  /// The DNS settings in network interface.
  final pulumi.Input<NetworkInterfaceDnsSettings?>? dnsSettings,

  /// If the network interface is configured for accelerated networking. Not applicable to VM sizes which require accelerated networking.
  final pulumi.Input<bool?>? enableAcceleratedNetworking,

  /// Indicates whether IP forwarding is enabled on this network interface.
  final pulumi.Input<bool?>? enableIPForwarding,

  /// The extended location of the network interface.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// A list of IPConfigurations of the network interface.
  final pulumi.Input<List<NetworkInterfaceIPConfiguration>?>? ipConfigurations,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Migration phase of Network Interface resource.
  final pulumi.Input<dynamic>? migrationPhase,

  /// The name of the network interface.
  final pulumi.Input<String?>? networkInterfaceName,

  /// The reference to the NetworkSecurityGroup resource.
  final pulumi.Input<NetworkSecurityGroup?>? networkSecurityGroup,

  /// Type of Network Interface resource.
  final pulumi.Input<dynamic>? nicType,

  /// Privatelinkservice of the network interface resource.
  final pulumi.Input<PrivateLinkService?>? privateLinkService,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// WorkloadType of the NetworkInterface for BareMetal resources
  final pulumi.Input<String?>? workloadType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auxiliaryMode': ?auxiliaryMode,
      'auxiliarySku': ?auxiliarySku,
      'disableTcpStateTracking': ?disableTcpStateTracking,
      'dnsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkInterfaceDnsSettings,
            Map<String, dynamic>
          >(dnsSettings, (value) => value.toMap()),
      'enableAcceleratedNetworking': ?enableAcceleratedNetworking,
      'enableIPForwarding': ?enableIPForwarding,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'id': ?id,
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterfaceIPConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceIPConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'migrationPhase': ?migrationPhase,
      'networkInterfaceName': ?networkInterfaceName,
      'networkSecurityGroup':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkSecurityGroup,
            Map<String, dynamic>
          >(networkSecurityGroup, (value) => value.toMap()),
      'nicType': ?nicType,
      'privateLinkService':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkService,
            Map<String, dynamic>
          >(privateLinkService, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'workloadType': ?workloadType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auxiliaryMode: pulumi.decodeOptionalInput(
        map['auxiliaryMode'],
        (value) => value,
      ),
      auxiliarySku: pulumi.decodeOptionalInput(
        map['auxiliarySku'],
        (value) => value,
      ),
      disableTcpStateTracking: pulumi.decodeOptionalInput(
        map['disableTcpStateTracking'],
        pulumi.decodeBool,
      ),
      dnsSettings: pulumi.decodeOptionalObjectInput(
        map['dnsSettings'],
        NetworkInterfaceDnsSettings.fromMap,
      ),
      enableAcceleratedNetworking: pulumi.decodeOptionalInput(
        map['enableAcceleratedNetworking'],
        pulumi.decodeBool,
      ),
      enableIPForwarding: pulumi.decodeOptionalInput(
        map['enableIPForwarding'],
        pulumi.decodeBool,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceIPConfiguration.fromMap,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      migrationPhase: pulumi.decodeOptionalInput(
        map['migrationPhase'],
        (value) => value,
      ),
      networkInterfaceName: pulumi.decodeOptionalInput(
        map['networkInterfaceName'],
        pulumi.decodeString,
      ),
      networkSecurityGroup: pulumi.decodeOptionalObjectInput(
        map['networkSecurityGroup'],
        NetworkSecurityGroup.fromMap,
      ),
      nicType: pulumi.decodeOptionalInput(map['nicType'], (value) => value),
      privateLinkService: pulumi.decodeOptionalObjectInput(
        map['privateLinkService'],
        PrivateLinkService.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workloadType: pulumi.decodeOptionalInput(
        map['workloadType'],
        pulumi.decodeString,
      ),
    );
  }
}
