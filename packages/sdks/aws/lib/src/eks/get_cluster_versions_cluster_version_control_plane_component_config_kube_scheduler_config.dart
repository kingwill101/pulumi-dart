// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_versions_cluster_version_control_plane_component_config_kube_scheduler_config_node_resources_fit.dart';

class const GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeSchedulerConfig({
  /// NodeResourcesFit plugin configuration with default value and constraints.
  required final pulumi.Input<
    List<
      GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeSchedulerConfigNodeResourcesFit
    >
  >
  nodeResourcesFits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeResourcesFits':
          pulumi.Input.mapInputValue<
            List<
              GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeSchedulerConfigNodeResourcesFit
            >,
            List<Map<String, dynamic>>
          >(
            nodeResourcesFits,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeSchedulerConfigNodeResourcesFit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeResourcesFits: pulumi.decodeInput(
        map['nodeResourcesFits'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterVersionsClusterVersionControlPlaneComponentConfigKubeSchedulerConfigNodeResourcesFit
              .fromMap,
        ),
      ),
    );
  }
}
