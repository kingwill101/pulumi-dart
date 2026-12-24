// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNetworkResourceConfigExistingNetwork({
  /// Name of the network to import, in the format
  /// `projects/{project}/global/networks/{network}`.
  required final pulumi.Input<String> network,

  /// Particular subnetwork to use, in the format
  /// `projects/{project}/regions/{region}/subnetworks/{subnetwork}`.
  required final pulumi.Input<String> subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'network': network, 'subnetwork': subnetwork};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
    );
  }
}
