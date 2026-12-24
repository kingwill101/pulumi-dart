// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_versions_cluster_version_control_plane_scaling_tier_control_plane_component_config_override.dart';

class const GetClusterVersionsClusterVersionControlPlaneScalingTier({
  /// Maximum API request concurrency supported by this tier.
  required final pulumi.Input<int> apiRequestConcurrency,

  /// Maximum cluster database size in GB supported by this tier.
  required final pulumi.Input<int> clusterDatabaseSizeGb,

  /// Control plane component configuration overrides specific to this tier (same structure as `controlPlaneComponentConfig`).
  required final pulumi.Input<
    List<
      GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverride
    >
  >
  controlPlaneComponentConfigOverrides,

  /// Maximum pod scheduling rate per second supported by this tier.
  required final pulumi.Input<int> podSchedulingRatePerSecond,

  /// The name of the scaling tier.
  required final pulumi.Input<String> tierName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiRequestConcurrency': apiRequestConcurrency,
      'clusterDatabaseSizeGb': clusterDatabaseSizeGb,
      'controlPlaneComponentConfigOverrides':
          pulumi.Input.mapInputValue<
            List<
              GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverride
            >,
            List<Map<String, dynamic>>
          >(
            controlPlaneComponentConfigOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'podSchedulingRatePerSecond': podSchedulingRatePerSecond,
      'tierName': tierName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiRequestConcurrency: pulumi.decodeInput(
        map['apiRequestConcurrency'],
        pulumi.decodeInt,
      ),
      clusterDatabaseSizeGb: pulumi.decodeInput(
        map['clusterDatabaseSizeGb'],
        pulumi.decodeInt,
      ),
      controlPlaneComponentConfigOverrides: pulumi.decodeInput(
        map['controlPlaneComponentConfigOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverride
              .fromMap,
        ),
      ),
      podSchedulingRatePerSecond: pulumi.decodeInput(
        map['podSchedulingRatePerSecond'],
        pulumi.decodeInt,
      ),
      tierName: pulumi.decodeInput(map['tierName'], pulumi.decodeString),
    );
  }
}
