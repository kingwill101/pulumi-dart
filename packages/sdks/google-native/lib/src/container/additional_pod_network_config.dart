// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'max_pods_constraint.dart';

/// AdditionalPodNetworkConfig is the configuration for additional pod networks within the NodeNetworkConfig message
class const AdditionalPodNetworkConfig({
  /// The maximum number of pods per node which use this pod network
  final pulumi.Input<MaxPodsConstraint?>? maxPodsPerNode,

  /// The name of the secondary range on the subnet which provides IP address for this pod range
  final pulumi.Input<String?>? secondaryPodRange,

  /// Name of the subnetwork where the additional pod network belongs
  final pulumi.Input<String?>? subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxPodsPerNode':
          ?pulumi.Input.mapOptionalInputValue<
            MaxPodsConstraint,
            Map<String, dynamic>
          >(maxPodsPerNode, (value) => value.toMap()),
      'secondaryPodRange': ?secondaryPodRange,
      'subnetwork': ?subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxPodsPerNode: pulumi.decodeOptionalObjectInput(
        map['maxPodsPerNode'],
        MaxPodsConstraint.fromMap,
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
