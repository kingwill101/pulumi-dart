// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'max_pods_constraint_response_container_v1beta1.dart';

/// AdditionalPodNetworkConfig is the configuration for additional pod networks within the NodeNetworkConfig message
class const AdditionalPodNetworkConfigResponseContainerV1beta1({
  /// The maximum number of pods per node which use this pod network
  required final pulumi.Input<MaxPodsConstraintResponseContainerV1beta1>
  maxPodsPerNode,

  /// The name of the secondary range on the subnet which provides IP address for this pod range
  required final pulumi.Input<String> secondaryPodRange,

  /// Name of the subnetwork where the additional pod network belongs
  required final pulumi.Input<String> subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxPodsPerNode':
          pulumi.Input.mapInputValue<
            MaxPodsConstraintResponseContainerV1beta1,
            Map<String, dynamic>
          >(maxPodsPerNode, (value) => value.toMap()),
      'secondaryPodRange': secondaryPodRange,
      'subnetwork': subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxPodsPerNode: pulumi.decodeObjectInput(
        map['maxPodsPerNode'],
        MaxPodsConstraintResponseContainerV1beta1.fromMap,
      ),
      secondaryPodRange: pulumi.decodeInput(
        map['secondaryPodRange'],
        pulumi.decodeString,
      ),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
    );
  }
}
