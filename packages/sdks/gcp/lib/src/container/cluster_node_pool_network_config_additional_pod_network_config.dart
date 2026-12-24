// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodePoolNetworkConfigAdditionalPodNetworkConfig({
  /// The maximum number of pods per node which use this pod network.
  final pulumi.Input<int?>? maxPodsPerNode,

  /// The name of the secondary range on the subnet which provides IP address for this pod range.
  final pulumi.Input<String?>? secondaryPodRange,

  /// The name or selfLink of the Google Compute Engine
  /// subnetwork in which the cluster's instances are launched.
  final pulumi.Input<String?>? subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxPodsPerNode': ?maxPodsPerNode,
      'secondaryPodRange': ?secondaryPodRange,
      'subnetwork': ?subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxPodsPerNode: pulumi.decodeOptionalInput(
        map['maxPodsPerNode'],
        pulumi.decodeInt,
      ),
      secondaryPodRange: pulumi.decodeOptionalInput(
        map['secondaryPodRange'],
        pulumi.decodeString,
      ),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
