// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HardwareInventoryNetworkInterfaceResponse({
  /// The current status of the link.
  required final pulumi.Input<String> linkStatus,

  /// The MAC address associated with this interface.
  required final pulumi.Input<String> macAddress,

  /// The name of the interface.
  required final pulumi.Input<String> name,

  /// The resource ID of the network interface for the port on the switch that this machine's interface is connected to.
  required final pulumi.Input<String> networkInterfaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkStatus': linkStatus,
      'macAddress': macAddress,
      'name': name,
      'networkInterfaceId': networkInterfaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkStatus: pulumi.decodeInput(map['linkStatus'], pulumi.decodeString),
      macAddress: pulumi.decodeInput(map['macAddress'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkInterfaceId: pulumi.decodeInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
