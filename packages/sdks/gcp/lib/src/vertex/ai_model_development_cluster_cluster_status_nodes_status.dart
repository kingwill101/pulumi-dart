// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_model_development_cluster_cluster_status_nodes_status_physical_host.dart';

class const AiModelDevelopmentClusterClusterStatusNodesStatus({
  /// (Output)
  /// Time when the TrainingService was created.
  final pulumi.Input<String?>? createTime,

  /// (Output)
  /// Human-readable detail about the current state.
  final pulumi.Input<String?>? detail,

  /// (Output)
  /// The XManager instance ID (for example, "xmc-").
  final pulumi.Input<String?>? instanceId,

  /// (Output)
  /// The name of the Compute Engine instance associated with the node.
  final pulumi.Input<String?>? instanceName,

  /// (Output)
  /// The time when the node's current state or detail last changed.
  final pulumi.Input<String?>? lastUpdateTime,

  /// (Output)
  /// The ID of the node pool.
  final pulumi.Input<String?>? nodePoolId,

  /// (Output)
  /// The type of the node pool.
  /// Possible values:
  /// NODE_POOL_TYPE_LOGIN
  /// NODE_POOL_TYPE_COMPUTE
  final pulumi.Input<String?>? nodePoolType,

  /// (Output)
  /// The state of the node.
  /// Possible values:
  /// PREPARING
  /// RUNNING
  /// ERROR
  /// UPDATING
  final pulumi.Input<String?>? nodeState,

  /// (Output)
  /// Physical Host Hardware information.
  /// Structure is documented below.
  final pulumi.Input<
    List<AiModelDevelopmentClusterClusterStatusNodesStatusPhysicalHost>?
  >?
  physicalHosts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'detail': ?detail,
      'instanceId': ?instanceId,
      'instanceName': ?instanceName,
      'lastUpdateTime': ?lastUpdateTime,
      'nodePoolId': ?nodePoolId,
      'nodePoolType': ?nodePoolType,
      'nodeState': ?nodeState,
      'physicalHosts':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiModelDevelopmentClusterClusterStatusNodesStatusPhysicalHost>,
            List<Map<String, dynamic>>
          >(
            physicalHosts,
            (value) =>
                pulumi.Input.encodeList<
                  AiModelDevelopmentClusterClusterStatusNodesStatusPhysicalHost,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      detail: pulumi.decodeOptionalInput(map['detail'], pulumi.decodeString),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      instanceName: pulumi.decodeOptionalInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      lastUpdateTime: pulumi.decodeOptionalInput(
        map['lastUpdateTime'],
        pulumi.decodeString,
      ),
      nodePoolId: pulumi.decodeOptionalInput(
        map['nodePoolId'],
        pulumi.decodeString,
      ),
      nodePoolType: pulumi.decodeOptionalInput(
        map['nodePoolType'],
        pulumi.decodeString,
      ),
      nodeState: pulumi.decodeOptionalInput(
        map['nodeState'],
        pulumi.decodeString,
      ),
      physicalHosts: pulumi.decodeOptionalInput(
        map['physicalHosts'],
        (value) => pulumi.decodeObjectList(
          value,
          AiModelDevelopmentClusterClusterStatusNodesStatusPhysicalHost.fromMap,
        ),
      ),
    );
  }
}
