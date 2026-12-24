// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Load balancing specific fields for network endpoint group.
class const NetworkEndpointGroupLbNetworkEndpointGroupResponseComputeBeta({
  /// The default port used if the port number is not specified in the network endpoint. [Deprecated] This field is deprecated.
  required final pulumi.Input<int> defaultPort,

  /// The URL of the network to which all network endpoints in the NEG belong. Uses "default" project network if unspecified. [Deprecated] This field is deprecated.
  required final pulumi.Input<String> network,

  /// Optional URL of the subnetwork to which all network endpoints in the NEG belong. [Deprecated] This field is deprecated.
  required final pulumi.Input<String> subnetwork,

  /// The URL of the zone where the network endpoint group is located. [Deprecated] This field is deprecated.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultPort': defaultPort,
      'network': network,
      'subnetwork': subnetwork,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultPort: pulumi.decodeInput(map['defaultPort'], pulumi.decodeInt),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
