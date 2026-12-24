// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_network_configuration_properties.dart';
import 'terminal_server_configuration.dart';

/// {@template pulumi_managednetworkfabric_network_fabric_args_doc}
/// The set of arguments for NetworkFabric.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_network_fabric_args_doc}
class const NetworkFabricArgs({
  /// Switch configuration description.
  final pulumi.Input<String?>? annotation,

  /// ASN of CE devices for CE/PE connectivity.
  required final pulumi.Input<double> fabricASN,

  /// The version of Network Fabric.
  final pulumi.Input<String?>? fabricVersion,

  /// IPv4Prefix for Management Network. Example: 10.1.0.0/19.
  required final pulumi.Input<String> ipv4Prefix,

  /// IPv6Prefix for Management Network. Example: 3FFE:FFFF:0:CD40::/59
  final pulumi.Input<String?>? ipv6Prefix,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Configuration to be used to setup the management network.
  required final pulumi.Input<ManagementNetworkConfigurationProperties>
  managementNetworkConfiguration,

  /// Azure resource ID for the NetworkFabricController the NetworkFabric belongs.
  required final pulumi.Input<String> networkFabricControllerId,

  /// Name of the Network Fabric.
  final pulumi.Input<String?>? networkFabricName,

  /// Supported Network Fabric SKU.Example: Compute / Aggregate racks. Once the user chooses a particular SKU, only supported racks can be added to the Network Fabric. The SKU determines whether it is a single / multi rack Network Fabric.
  required final pulumi.Input<String> networkFabricSku,

  /// Number of compute racks associated to Network Fabric.
  final pulumi.Input<int?>? rackCount,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Number of servers.Possible values are from 1-16.
  required final pulumi.Input<int> serverCountPerRack,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Network and credentials configuration currently applied to terminal server.
  required final pulumi.Input<TerminalServerConfiguration>
  terminalServerConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotation': ?annotation,
      'fabricASN': fabricASN,
      'fabricVersion': ?fabricVersion,
      'ipv4Prefix': ipv4Prefix,
      'ipv6Prefix': ?ipv6Prefix,
      'location': ?location,
      'managementNetworkConfiguration':
          pulumi.Input.mapInputValue<
            ManagementNetworkConfigurationProperties,
            Map<String, dynamic>
          >(managementNetworkConfiguration, (value) => value.toMap()),
      'networkFabricControllerId': networkFabricControllerId,
      'networkFabricName': ?networkFabricName,
      'networkFabricSku': networkFabricSku,
      'rackCount': ?rackCount,
      'resourceGroupName': resourceGroupName,
      'serverCountPerRack': serverCountPerRack,
      'tags': ?tags,
      'terminalServerConfiguration':
          pulumi.Input.mapInputValue<
            TerminalServerConfiguration,
            Map<String, dynamic>
          >(terminalServerConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      fabricASN: pulumi.decodeInput(map['fabricASN'], pulumi.decodeNumber),
      fabricVersion: pulumi.decodeOptionalInput(
        map['fabricVersion'],
        pulumi.decodeString,
      ),
      ipv4Prefix: pulumi.decodeInput(map['ipv4Prefix'], pulumi.decodeString),
      ipv6Prefix: pulumi.decodeOptionalInput(
        map['ipv6Prefix'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managementNetworkConfiguration: pulumi.decodeObjectInput(
        map['managementNetworkConfiguration'],
        ManagementNetworkConfigurationProperties.fromMap,
      ),
      networkFabricControllerId: pulumi.decodeInput(
        map['networkFabricControllerId'],
        pulumi.decodeString,
      ),
      networkFabricName: pulumi.decodeOptionalInput(
        map['networkFabricName'],
        pulumi.decodeString,
      ),
      networkFabricSku: pulumi.decodeInput(
        map['networkFabricSku'],
        pulumi.decodeString,
      ),
      rackCount: pulumi.decodeOptionalInput(map['rackCount'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverCountPerRack: pulumi.decodeInput(
        map['serverCountPerRack'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      terminalServerConfiguration: pulumi.decodeObjectInput(
        map['terminalServerConfiguration'],
        TerminalServerConfiguration.fromMap,
      ),
    );
  }
}
