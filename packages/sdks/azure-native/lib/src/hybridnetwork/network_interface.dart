// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_ipconfiguration.dart';

/// Network interface properties.
class const NetworkInterface({
  /// A list of IP configurations of the network interface.
  final pulumi.Input<List<NetworkInterfaceIPConfiguration>?>? ipConfigurations,

  /// The MAC address of the network interface.
  final pulumi.Input<String?>? macAddress,

  /// The name of the network interface.
  final pulumi.Input<String?>? networkInterfaceName,

  /// The type of the VM switch.
  final pulumi.Input<dynamic>? vmSwitchType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'macAddress': ?macAddress,
      'networkInterfaceName': ?networkInterfaceName,
      'vmSwitchType': ?vmSwitchType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceIPConfiguration.fromMap,
        ),
      ),
      macAddress: pulumi.decodeOptionalInput(
        map['macAddress'],
        pulumi.decodeString,
      ),
      networkInterfaceName: pulumi.decodeOptionalInput(
        map['networkInterfaceName'],
        pulumi.decodeString,
      ),
      vmSwitchType: pulumi.decodeOptionalInput(
        map['vmSwitchType'],
        (value) => value,
      ),
    );
  }
}
