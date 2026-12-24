// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_versions_cluster_version_control_plane_component_config_kube_api_server_config_event_ttl.dart';
import 'get_cluster_versions_cluster_version_control_plane_component_config_kube_api_server_config_service_node_port_range.dart';

class const GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeApiServerConfig({
  /// Event TTL configuration with default value and constraints.
  required final pulumi.Input<
    List<
      GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeApiServerConfigEventTtl
    >
  >
  eventTtls,

  /// Service node port range configuration with default value and constraints.
  required final pulumi.Input<
    List<
      GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeApiServerConfigServiceNodePortRange
    >
  >
  serviceNodePortRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventTtls':
          pulumi.Input.mapInputValue<
            List<
              GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeApiServerConfigEventTtl
            >,
            List<Map<String, dynamic>>
          >(
            eventTtls,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeApiServerConfigEventTtl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceNodePortRanges':
          pulumi.Input.mapInputValue<
            List<
              GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeApiServerConfigServiceNodePortRange
            >,
            List<Map<String, dynamic>>
          >(
            serviceNodePortRanges,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeApiServerConfigServiceNodePortRange,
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
          GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeApiServerConfigEventTtl
              .fromMap,
        ),
      ),
      serviceNodePortRanges: pulumi.decodeInput(
        map['serviceNodePortRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeApiServerConfigServiceNodePortRange
              .fromMap,
        ),
      ),
    );
  }
}
