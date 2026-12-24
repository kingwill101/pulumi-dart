// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetExadataInfrastructureEstimatedPatchingTime({
  /// The estimated time required in minutes for database server patching.
  required final pulumi.Input<int> estimatedDbServerPatchingTime,

  /// The estimated time required in minutes for network switch patching.
  required final pulumi.Input<int> estimatedNetworkSwitchesPatchingTime,

  /// The estimated time required in minutes for storage server patching.
  required final pulumi.Input<int> estimatedStorageServerPatchingTime,

  /// The estimated total time required in minutes for all patching operations.
  required final pulumi.Input<int> totalEstimatedPatchingTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'estimatedDbServerPatchingTime': estimatedDbServerPatchingTime,
      'estimatedNetworkSwitchesPatchingTime':
          estimatedNetworkSwitchesPatchingTime,
      'estimatedStorageServerPatchingTime': estimatedStorageServerPatchingTime,
      'totalEstimatedPatchingTime': totalEstimatedPatchingTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      estimatedDbServerPatchingTime: pulumi.decodeInput(
        map['estimatedDbServerPatchingTime'],
        pulumi.decodeInt,
      ),
      estimatedNetworkSwitchesPatchingTime: pulumi.decodeInput(
        map['estimatedNetworkSwitchesPatchingTime'],
        pulumi.decodeInt,
      ),
      estimatedStorageServerPatchingTime: pulumi.decodeInput(
        map['estimatedStorageServerPatchingTime'],
        pulumi.decodeInt,
      ),
      totalEstimatedPatchingTime: pulumi.decodeInput(
        map['totalEstimatedPatchingTime'],
        pulumi.decodeInt,
      ),
    );
  }
}
