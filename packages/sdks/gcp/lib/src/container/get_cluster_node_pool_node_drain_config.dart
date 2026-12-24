// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolNodeDrainConfig({
  /// The duration of the grace termination period for node drain.
  required final pulumi.Input<String> graceTerminationDuration,

  /// The duration of the PDB timeout period for node drain.
  required final pulumi.Input<String> pdbTimeoutDuration,

  /// Whether to respect PodDisruptionBudget policy during node pool deletion.
  required final pulumi.Input<bool> respectPdbDuringNodePoolDeletion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'graceTerminationDuration': graceTerminationDuration,
      'pdbTimeoutDuration': pdbTimeoutDuration,
      'respectPdbDuringNodePoolDeletion': respectPdbDuringNodePoolDeletion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      graceTerminationDuration: pulumi.decodeInput(
        map['graceTerminationDuration'],
        pulumi.decodeString,
      ),
      pdbTimeoutDuration: pulumi.decodeInput(
        map['pdbTimeoutDuration'],
        pulumi.decodeString,
      ),
      respectPdbDuringNodePoolDeletion: pulumi.decodeInput(
        map['respectPdbDuringNodePoolDeletion'],
        pulumi.decodeBool,
      ),
    );
  }
}
