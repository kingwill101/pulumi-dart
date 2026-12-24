// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_versions_cluster_version_control_plane_component_config.dart';
import 'get_cluster_versions_cluster_version_control_plane_scaling_tier.dart';

class const GetClusterVersionsClusterVersion({
  /// Type of clusters to filter by.
  /// Currently, the only valid value is `eks`.
  required final pulumi.Input<String> clusterType,

  /// Kubernetes version supported by EKS.
  required final pulumi.Input<String> clusterVersion,

  /// Default control plane component configuration and constraints for this version.
  required final pulumi.Input<
    List<GetClusterVersionsClusterVersionControlPlaneComponentConfig>
  >
  controlPlaneComponentConfigs,

  /// Available provisioned control plane scaling tiers and their capabilities.
  required final pulumi.Input<
    List<GetClusterVersionsClusterVersionControlPlaneScalingTier>
  >
  controlPlaneScalingTiers,

  /// Default EKS platform version for the cluster version.
  required final pulumi.Input<String> defaultPlatformVersion,

  /// Default Kubernetes version for the cluster version.
  required final pulumi.Input<bool> defaultVersion,

  /// End of extended support date for the cluster version.
  required final pulumi.Input<String> endOfExtendedSupportDate,

  /// End of standard support date for the cluster version.
  required final pulumi.Input<String> endOfStandardSupportDate,

  /// Kubernetes patch version for the cluster version.
  required final pulumi.Input<String> kubernetesPatchVersion,

  /// Release date of the cluster version.
  required final pulumi.Input<String> releaseDate,

  /// Status of the EKS cluster versions to list.
  /// Valid values are `STANDARD_SUPPORT` or `UNSUPPORTED` or `EXTENDED_SUPPORT`.
  required final pulumi.Input<String> versionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterType': clusterType,
      'clusterVersion': clusterVersion,
      'controlPlaneComponentConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterVersionsClusterVersionControlPlaneComponentConfig>,
            List<Map<String, dynamic>>
          >(
            controlPlaneComponentConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterVersionsClusterVersionControlPlaneComponentConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'controlPlaneScalingTiers':
          pulumi.Input.mapInputValue<
            List<GetClusterVersionsClusterVersionControlPlaneScalingTier>,
            List<Map<String, dynamic>>
          >(
            controlPlaneScalingTiers,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterVersionsClusterVersionControlPlaneScalingTier,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultPlatformVersion': defaultPlatformVersion,
      'defaultVersion': defaultVersion,
      'endOfExtendedSupportDate': endOfExtendedSupportDate,
      'endOfStandardSupportDate': endOfStandardSupportDate,
      'kubernetesPatchVersion': kubernetesPatchVersion,
      'releaseDate': releaseDate,
      'versionStatus': versionStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterType: pulumi.decodeInput(map['clusterType'], pulumi.decodeString),
      clusterVersion: pulumi.decodeInput(
        map['clusterVersion'],
        pulumi.decodeString,
      ),
      controlPlaneComponentConfigs: pulumi.decodeInput(
        map['controlPlaneComponentConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterVersionsClusterVersionControlPlaneComponentConfig.fromMap,
        ),
      ),
      controlPlaneScalingTiers: pulumi.decodeInput(
        map['controlPlaneScalingTiers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterVersionsClusterVersionControlPlaneScalingTier.fromMap,
        ),
      ),
      defaultPlatformVersion: pulumi.decodeInput(
        map['defaultPlatformVersion'],
        pulumi.decodeString,
      ),
      defaultVersion: pulumi.decodeInput(
        map['defaultVersion'],
        pulumi.decodeBool,
      ),
      endOfExtendedSupportDate: pulumi.decodeInput(
        map['endOfExtendedSupportDate'],
        pulumi.decodeString,
      ),
      endOfStandardSupportDate: pulumi.decodeInput(
        map['endOfStandardSupportDate'],
        pulumi.decodeString,
      ),
      kubernetesPatchVersion: pulumi.decodeInput(
        map['kubernetesPatchVersion'],
        pulumi.decodeString,
      ),
      releaseDate: pulumi.decodeInput(map['releaseDate'], pulumi.decodeString),
      versionStatus: pulumi.decodeInput(
        map['versionStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
