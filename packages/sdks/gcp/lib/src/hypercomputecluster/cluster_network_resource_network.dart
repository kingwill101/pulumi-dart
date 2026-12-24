// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNetworkResourceNetwork({
  /// Name of the network, in the format
  /// 'projects/{project}/global/networks/{network}'.
  final pulumi.Input<String?>? network,

  /// Name of the particular subnetwork being used by the cluster, in the format
  /// 'projects/{project}/regions/{region}/subnetworks/{subnetwork}'.
  final pulumi.Input<String?>? subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'network': ?network, 'subnetwork': ?subnetwork};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
