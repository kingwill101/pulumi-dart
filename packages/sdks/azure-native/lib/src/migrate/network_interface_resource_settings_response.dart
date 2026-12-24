// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nic_ip_configuration_resource_settings_response.dart';

/// Defines the network interface resource settings.
class const NetworkInterfaceResourceSettingsResponse({
  /// Gets or sets a value indicating whether accelerated networking is enabled.
  final pulumi.Input<bool?>? enableAcceleratedNetworking,

  /// Gets or sets the IP configurations of the NIC.
  final pulumi.Input<List<NicIpConfigurationResourceSettingsResponse>?>?
  ipConfigurations,

  /// The resource type. For example, the value can be Microsoft.Compute/virtualMachines.
  /// Expected value is 'Microsoft.Network/networkInterfaces'.
  required final pulumi.Input<String> resourceType,

  /// Gets or sets the Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Gets or sets the target resource group name.
  final pulumi.Input<String?>? targetResourceGroupName,

  /// Gets or sets the target Resource name.
  final pulumi.Input<String?>? targetResourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableAcceleratedNetworking': ?enableAcceleratedNetworking,
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<NicIpConfigurationResourceSettingsResponse>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NicIpConfigurationResourceSettingsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceType': resourceType,
      'tags': ?tags,
      'targetResourceGroupName': ?targetResourceGroupName,
      'targetResourceName': ?targetResourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableAcceleratedNetworking: pulumi.decodeOptionalInput(
        map['enableAcceleratedNetworking'],
        pulumi.decodeBool,
      ),
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NicIpConfigurationResourceSettingsResponse.fromMap,
        ),
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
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
