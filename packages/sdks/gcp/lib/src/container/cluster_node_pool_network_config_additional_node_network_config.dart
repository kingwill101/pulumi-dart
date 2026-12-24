// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodePoolNetworkConfigAdditionalNodeNetworkConfig({
  /// The name or selfLink of the Google Compute Engine
  /// network to which the cluster is connected. For Shared VPC, set this to the self link of the
  /// shared network.
  final pulumi.Input<String?>? network,

  /// The IP stack type of the additional node interface. Possible values are IPV4, IPV4_IPV6 and IPV6. If unset, the value is inferred from the additional subnetwork.
  final pulumi.Input<String?>? stackType,

  /// The name or selfLink of the Google Compute Engine
  /// subnetwork in which the cluster's instances are launched.
  final pulumi.Input<String?>? subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'network': ?network,
      'stackType': ?stackType,
      'subnetwork': ?subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      stackType: pulumi.decodeOptionalInput(
        map['stackType'],
        pulumi.decodeString,
      ),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
