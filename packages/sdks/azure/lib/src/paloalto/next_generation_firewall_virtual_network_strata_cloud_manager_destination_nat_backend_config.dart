// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NextGenerationFirewallVirtualNetworkStrataCloudManagerDestinationNatBackendConfig({
  /// The port number to send traffic to.
  required final pulumi.Input<int> port,

  /// The public IP Address to send the traffic to.
  required final pulumi.Input<String> publicIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'port': port, 'publicIpAddress': publicIpAddress};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      publicIpAddress: pulumi.decodeInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
