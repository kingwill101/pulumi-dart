// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_orchestrator_slurm.dart';

class const ClusterOrchestrator({
  /// When set in Orchestrator, indicates that the cluster should use
  /// [Slurm](https://slurm.schedmd.com/) as the orchestrator.
  /// Structure is documented below.
  final pulumi.Input<ClusterOrchestratorSlurm?>? slurm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'slurm':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterOrchestratorSlurm,
            Map<String, dynamic>
          >(slurm, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      slurm: pulumi.decodeOptionalObjectInput(
        map['slurm'],
        ClusterOrchestratorSlurm.fromMap,
      ),
    );
  }
}
