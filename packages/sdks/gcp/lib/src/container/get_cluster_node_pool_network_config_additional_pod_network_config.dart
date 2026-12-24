// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolNetworkConfigAdditionalPodNetworkConfig({
  /// The maximum number of pods per node which use this pod network.
  required final pulumi.Input<int> maxPodsPerNode,

  /// The name of the secondary range on the subnet which provides IP address for this pod range.
  required final pulumi.Input<String> secondaryPodRange,

  /// Name of the subnetwork where the additional pod network belongs.
  required final pulumi.Input<String> subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxPodsPerNode': maxPodsPerNode,
      'secondaryPodRange': secondaryPodRange,
      'subnetwork': subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxPodsPerNode: pulumi.decodeInput(
        map['maxPodsPerNode'],
        pulumi.decodeInt,
      ),
      secondaryPodRange: pulumi.decodeInput(
        map['secondaryPodRange'],
        pulumi.decodeString,
      ),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
    );
  }
}
