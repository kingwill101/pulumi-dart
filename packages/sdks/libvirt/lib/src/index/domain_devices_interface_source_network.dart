// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceSourceNetwork({
  /// Defines the bridge device that connects the network interface to the host's network.
  final pulumi.Input<String?>? bridge,

  /// Sets the name of the virtual network to which the network interface connects.
  final pulumi.Input<String?>? network,

  /// Configures the port group for the network interface, categorizing it within network management frameworks.
  final pulumi.Input<String?>? portGroup,

  /// Defines the identifier for the port within the network configuration, aiding in managing network traffic.
  final pulumi.Input<String?>? portId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bridge': ?bridge,
      'network': ?network,
      'portGroup': ?portGroup,
      'portId': ?portId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bridge: pulumi.decodeOptionalInput(map['bridge'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      portGroup: pulumi.decodeOptionalInput(
        map['portGroup'],
        pulumi.decodeString,
      ),
      portId: pulumi.decodeOptionalInput(map['portId'], pulumi.decodeString),
    );
  }
}
