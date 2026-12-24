// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualNetworkGatewayConnectionCustomBgpAddresses({
  /// single IP address that is part of the `azure.network.VirtualNetworkGateway` ipConfiguration (first one)
  required final pulumi.Input<String> primary,

  /// single IP address that is part of the `azure.network.VirtualNetworkGateway` ipConfiguration (second one)
  final pulumi.Input<String?>? secondary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'primary': primary, 'secondary': ?secondary};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primary: pulumi.decodeInput(map['primary'], pulumi.decodeString),
      secondary: pulumi.decodeOptionalInput(
        map['secondary'],
        pulumi.decodeString,
      ),
    );
  }
}
