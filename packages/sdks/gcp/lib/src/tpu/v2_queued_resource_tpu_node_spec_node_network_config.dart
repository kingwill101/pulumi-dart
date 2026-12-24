// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2QueuedResourceTpuNodeSpecNodeNetworkConfig({
  /// Allows the TPU node to send and receive packets with non-matching destination or source
  /// IPs. This is required if you plan to use the TPU workers to forward routes.
  final pulumi.Input<bool?>? canIpForward,

  /// Indicates that external IP addresses would be associated with the TPU workers. If set to
  /// false, the specified subnetwork or network should have Private Google Access enabled.
  final pulumi.Input<bool?>? enableExternalIps,

  /// The name of the network for the TPU node. It must be a preexisting Google Compute Engine
  /// network. If none is provided, "default" will be used.
  final pulumi.Input<String?>? network,

  /// Specifies networking queue count for TPU VM instance's network interface.
  final pulumi.Input<int?>? queueCount,

  /// The name of the subnetwork for the TPU node. It must be a preexisting Google Compute
  /// Engine subnetwork. If none is provided, "default" will be used.
  final pulumi.Input<String?>? subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canIpForward': ?canIpForward,
      'enableExternalIps': ?enableExternalIps,
      'network': ?network,
      'queueCount': ?queueCount,
      'subnetwork': ?subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canIpForward: pulumi.decodeOptionalInput(
        map['canIpForward'],
        pulumi.decodeBool,
      ),
      enableExternalIps: pulumi.decodeOptionalInput(
        map['enableExternalIps'],
        pulumi.decodeBool,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      queueCount: pulumi.decodeOptionalInput(
        map['queueCount'],
        pulumi.decodeInt,
      ),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
