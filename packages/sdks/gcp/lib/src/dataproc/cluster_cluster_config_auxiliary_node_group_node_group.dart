// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_cluster_config_auxiliary_node_group_node_group_node_group_config.dart';

class const ClusterClusterConfigAuxiliaryNodeGroupNodeGroup({
  /// The Node group resource name.
  final pulumi.Input<String?>? name,

  /// The node group instance group configuration.
  final pulumi.Input<
    ClusterClusterConfigAuxiliaryNodeGroupNodeGroupNodeGroupConfig?
  >?
  nodeGroupConfig,

  /// Node group roles.
  /// One of `"DRIVER"`.
  required final pulumi.Input<List<String>> roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'nodeGroupConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigAuxiliaryNodeGroupNodeGroupNodeGroupConfig,
            Map<String, dynamic>
          >(nodeGroupConfig, (value) => value.toMap()),
      'roles': roles,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeGroupConfig: pulumi.decodeOptionalObjectInput(
        map['nodeGroupConfig'],
        ClusterClusterConfigAuxiliaryNodeGroupNodeGroupNodeGroupConfig.fromMap,
      ),
      roles: pulumi.decodeInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
