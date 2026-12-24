// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualNetworkSubnetSharedPublicIpAddressAllowedPort({
  /// The port on the Virtual Machine that the traffic will be sent to.
  final pulumi.Input<int?>? backendPort,

  /// The transport protocol that the traffic will use. Possible values are `TCP` and `UDP`.
  final pulumi.Input<String?>? transportProtocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPort': ?backendPort,
      'transportProtocol': ?transportProtocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPort: pulumi.decodeOptionalInput(
        map['backendPort'],
        pulumi.decodeInt,
      ),
      transportProtocol: pulumi.decodeOptionalInput(
        map['transportProtocol'],
        pulumi.decodeString,
      ),
    );
  }
}
