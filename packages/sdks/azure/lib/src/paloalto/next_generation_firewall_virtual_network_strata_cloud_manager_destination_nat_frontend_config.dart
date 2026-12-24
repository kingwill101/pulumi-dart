// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NextGenerationFirewallVirtualNetworkStrataCloudManagerDestinationNatFrontendConfig({
  /// The port on which traffic will be received.
  required final pulumi.Input<int> port,

  /// The ID of the Public IP Address resource the traffic will be received on.
  required final pulumi.Input<String> publicIpAddressId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'port': port,
      'publicIpAddressId': publicIpAddressId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      publicIpAddressId: pulumi.decodeInput(
        map['publicIpAddressId'],
        pulumi.decodeString,
      ),
    );
  }
}
