// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Each logical network interface is effectively a network and IP pair.
class const LogicalNetworkInterfaceResponse({
  /// Whether this interface is the default gateway for the instance. Only one interface can be the default gateway for the instance.
  required final pulumi.Input<bool> defaultGateway,

  /// IP address in the network
  required final pulumi.Input<String> ipAddress,

  /// Name of the network
  required final pulumi.Input<String> network,

  /// Type of network.
  required final pulumi.Input<String> networkType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultGateway': defaultGateway,
      'ipAddress': ipAddress,
      'network': network,
      'networkType': networkType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultGateway: pulumi.decodeInput(
        map['defaultGateway'],
        pulumi.decodeBool,
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      networkType: pulumi.decodeInput(map['networkType'], pulumi.decodeString),
    );
  }
}
