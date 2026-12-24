// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_private_cloud_management_cluster_autoscaling_setting.dart';
import 'get_private_cloud_management_cluster_node_type_config.dart';
import 'get_private_cloud_management_cluster_stretched_cluster_config.dart';

class const GetPrivateCloudManagementCluster({
  /// Configuration of the autoscaling applied to this cluster
  /// Private cloud must have a minimum of 3 nodes to add autoscale settings
  required final pulumi.Input<
    List<GetPrivateCloudManagementClusterAutoscalingSetting>
  >
  autoscalingSettings,

  /// The user-provided identifier of the new Cluster. The identifier must meet the following requirements:
  /// * Only contains 1-63 alphanumeric characters and hyphens
  /// * Begins with an alphabetical character
  /// * Ends with a non-hyphen character
  /// * Not formatted as a UUID
  /// * Complies with RFC 1034 (https://datatracker.ietf.org/doc/html/rfc1034) (section 3.5)
  required final pulumi.Input<String> clusterId,

  /// The map of cluster node types in this cluster,
  /// where the key is canonical identifier of the node type (corresponds to the NodeType).
  required final pulumi.Input<
    List<GetPrivateCloudManagementClusterNodeTypeConfig>
  >
  nodeTypeConfigs,

  /// The stretched cluster configuration for the private cloud.
  required final pulumi.Input<
    List<GetPrivateCloudManagementClusterStretchedClusterConfig>
  >
  stretchedClusterConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingSettings':
          pulumi.Input.mapInputValue<
            List<GetPrivateCloudManagementClusterAutoscalingSetting>,
            List<Map<String, dynamic>>
          >(
            autoscalingSettings,
            (value) =>
                pulumi.Input.encodeList<
                  GetPrivateCloudManagementClusterAutoscalingSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clusterId': clusterId,
      'nodeTypeConfigs':
          pulumi.Input.mapInputValue<
            List<GetPrivateCloudManagementClusterNodeTypeConfig>,
            List<Map<String, dynamic>>
          >(
            nodeTypeConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetPrivateCloudManagementClusterNodeTypeConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stretchedClusterConfigs':
          pulumi.Input.mapInputValue<
            List<GetPrivateCloudManagementClusterStretchedClusterConfig>,
            List<Map<String, dynamic>>
          >(
            stretchedClusterConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetPrivateCloudManagementClusterStretchedClusterConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingSettings: pulumi.decodeInput(
        map['autoscalingSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPrivateCloudManagementClusterAutoscalingSetting.fromMap,
        ),
      ),
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      nodeTypeConfigs: pulumi.decodeInput(
        map['nodeTypeConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPrivateCloudManagementClusterNodeTypeConfig.fromMap,
        ),
      ),
      stretchedClusterConfigs: pulumi.decodeInput(
        map['stretchedClusterConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPrivateCloudManagementClusterStretchedClusterConfig.fromMap,
        ),
      ),
    );
  }
}
