// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network related configurations.
class const NetworkConfigResponseTpuV2alpha1({
  /// Allows the TPU node to send and receive packets with non-matching destination or source IPs. This is required if you plan to use the TPU workers to forward routes.
  required final pulumi.Input<bool> canIpForward,

  /// Indicates that external IP addresses would be associated with the TPU workers. If set to false, the specified subnetwork or network should have Private Google Access enabled.
  required final pulumi.Input<bool> enableExternalIps,

  /// The name of the network for the TPU node. It must be a preexisting Google Compute Engine network. If none is provided, "default" will be used.
  required final pulumi.Input<String> network,

  /// The name of the subnetwork for the TPU node. It must be a preexisting Google Compute Engine subnetwork. If none is provided, "default" will be used.
  required final pulumi.Input<String> subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canIpForward': canIpForward,
      'enableExternalIps': enableExternalIps,
      'network': network,
      'subnetwork': subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canIpForward: pulumi.decodeInput(map['canIpForward'], pulumi.decodeBool),
      enableExternalIps: pulumi.decodeInput(
        map['enableExternalIps'],
        pulumi.decodeBool,
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
    );
  }
}
