// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodePoolNodeDrainConfig({
  /// The duration of the grace termination period for node drain.
  final pulumi.Input<String?>? graceTerminationDuration,

  /// The duration of the PDB timeout period for node drain.
  final pulumi.Input<String?>? pdbTimeoutDuration,

  /// Whether to respect PodDisruptionBudget policy during node pool deletion.
  final pulumi.Input<bool?>? respectPdbDuringNodePoolDeletion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'graceTerminationDuration': ?graceTerminationDuration,
      'pdbTimeoutDuration': ?pdbTimeoutDuration,
      'respectPdbDuringNodePoolDeletion': ?respectPdbDuringNodePoolDeletion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      graceTerminationDuration: pulumi.decodeOptionalInput(
        map['graceTerminationDuration'],
        pulumi.decodeString,
      ),
      pdbTimeoutDuration: pulumi.decodeOptionalInput(
        map['pdbTimeoutDuration'],
        pulumi.decodeString,
      ),
      respectPdbDuringNodePoolDeletion: pulumi.decodeOptionalInput(
        map['respectPdbDuringNodePoolDeletion'],
        pulumi.decodeBool,
      ),
    );
  }
}
