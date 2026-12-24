// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_model_development_cluster_orchestrator_spec_kubernetes_spec.dart';
import 'ai_model_development_cluster_orchestrator_spec_slurm_spec.dart';

class const AiModelDevelopmentClusterOrchestratorSpec({
  /// The GKE orchestrator related spec of the cluster.
  final pulumi.Input<AiModelDevelopmentClusterOrchestratorSpecKubernetesSpec?>?
  kubernetesSpec,

  /// The Slurm orchestrator related spec of the cluster.
  final pulumi.Input<AiModelDevelopmentClusterOrchestratorSpecSlurmSpec?>?
  slurmSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetesSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiModelDevelopmentClusterOrchestratorSpecKubernetesSpec,
            Map<String, dynamic>
          >(kubernetesSpec, (value) => value.toMap()),
      'slurmSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiModelDevelopmentClusterOrchestratorSpecSlurmSpec,
            Map<String, dynamic>
          >(slurmSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubernetesSpec: pulumi.decodeOptionalObjectInput(
        map['kubernetesSpec'],
        AiModelDevelopmentClusterOrchestratorSpecKubernetesSpec.fromMap,
      ),
      slurmSpec: pulumi.decodeOptionalObjectInput(
        map['slurmSpec'],
        AiModelDevelopmentClusterOrchestratorSpecSlurmSpec.fromMap,
      ),
    );
  }
}
