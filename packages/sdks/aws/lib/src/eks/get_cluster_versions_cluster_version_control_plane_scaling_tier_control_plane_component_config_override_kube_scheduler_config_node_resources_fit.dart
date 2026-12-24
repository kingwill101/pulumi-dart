// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_versions_cluster_version_control_plane_scaling_tier_control_plane_component_config_override_kube_scheduler_config_node_resources_fit_scoring_strategy.dart';

class const GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeSchedulerConfigNodeResourcesFit({
  /// Allowed values for the strategy type.
  required final pulumi.Input<
    List<
      GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeSchedulerConfigNodeResourcesFitScoringStrategy
    >
  >
  scoringStrategies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scoringStrategies':
          pulumi.Input.mapInputValue<
            List<
              GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeSchedulerConfigNodeResourcesFitScoringStrategy
            >,
            List<Map<String, dynamic>>
          >(
            scoringStrategies,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeSchedulerConfigNodeResourcesFitScoringStrategy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scoringStrategies: pulumi.decodeInput(
        map['scoringStrategies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeSchedulerConfigNodeResourcesFitScoringStrategy
              .fromMap,
        ),
      ),
    );
  }
}
