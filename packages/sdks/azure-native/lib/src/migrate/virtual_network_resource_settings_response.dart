// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet_resource_settings_response.dart';

/// Defines the virtual network resource settings.
class const VirtualNetworkResourceSettingsResponse({
  /// Gets or sets the address prefixes for the virtual network.
  final pulumi.Input<List<String>?>? addressSpace,

  /// Gets or sets DHCPOptions that contains an array of DNS servers available to VMs
  /// deployed in the virtual network.
  final pulumi.Input<List<String>?>? dnsServers,

  /// Gets or sets a value indicating whether gets or sets whether the
  /// DDOS protection should be switched on.
  final pulumi.Input<bool?>? enableDdosProtection,

  /// The resource type. For example, the value can be Microsoft.Compute/virtualMachines.
  /// Expected value is 'Microsoft.Network/virtualNetworks'.
  required final pulumi.Input<String> resourceType,

  /// Gets or sets List of subnets in a VirtualNetwork.
  final pulumi.Input<List<SubnetResourceSettingsResponse>?>? subnets,

  /// Gets or sets the Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Gets or sets the target resource group name.
  final pulumi.Input<String?>? targetResourceGroupName,

  /// Gets or sets the target Resource name.
  final pulumi.Input<String?>? targetResourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressSpace': ?addressSpace,
      'dnsServers': ?dnsServers,
      'enableDdosProtection': ?enableDdosProtection,
      'resourceType': resourceType,
      'subnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubnetResourceSettingsResponse>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<
                  SubnetResourceSettingsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'targetResourceGroupName': ?targetResourceGroupName,
      'targetResourceName': ?targetResourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressSpace: pulumi.decodeOptionalInput(
        map['addressSpace'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableDdosProtection: pulumi.decodeOptionalInput(
        map['enableDdosProtection'],
        pulumi.decodeBool,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(
          value,
          SubnetResourceSettingsResponse.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceGroupName: pulumi.decodeOptionalInput(
        map['targetResourceGroupName'],
        pulumi.decodeString,
      ),
      targetResourceName: pulumi.decodeOptionalInput(
        map['targetResourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
