// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network configuration for ManagementServer instance.
class const NetworkConfigResponse({
  /// Optional. The resource name of the Google Compute Engine VPC network to which the ManagementServer instance is connected.
  required final pulumi.Input<String> network,

  /// Optional. The network connect mode of the ManagementServer instance. For this version, only PRIVATE_SERVICE_ACCESS is supported.
  required final pulumi.Input<String> peeringMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'network': network, 'peeringMode': peeringMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      peeringMode: pulumi.decodeInput(map['peeringMode'], pulumi.decodeString),
    );
  }
}
