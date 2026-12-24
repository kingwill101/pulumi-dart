// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_versions_cluster_version_control_plane_scaling_tier_control_plane_component_config_override_kube_api_server_config_event_ttl.dart';
import 'get_cluster_versions_cluster_version_control_plane_scaling_tier_control_plane_component_config_override_kube_api_server_config_service_node_port_range.dart';

class const GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeApiServerConfig({
  /// Event TTL configuration with default value and constraints.
  required final pulumi.Input<
    List<
      GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeApiServerConfigEventTtl
    >
  >
  eventTtls,

  /// Service node port range configuration with default value and constraints.
  required final pulumi.Input<
    List<
      GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeApiServerConfigServiceNodePortRange
    >
  >
  serviceNodePortRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventTtls':
          pulumi.Input.mapInputValue<
            List<
              GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeApiServerConfigEventTtl
            >,
            List<Map<String, dynamic>>
          >(
            eventTtls,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeApiServerConfigEventTtl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceNodePortRanges':
          pulumi.Input.mapInputValue<
            List<
              GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeApiServerConfigServiceNodePortRange
            >,
            List<Map<String, dynamic>>
          >(
            serviceNodePortRanges,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeApiServerConfigServiceNodePortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventTtls: pulumi.decodeInput(
        map['eventTtls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeApiServerConfigEventTtl
              .fromMap,
        ),
      ),
      serviceNodePortRanges: pulumi.decodeInput(
        map['serviceNodePortRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeApiServerConfigServiceNodePortRange
              .fromMap,
        ),
      ),
    );
  }
}
