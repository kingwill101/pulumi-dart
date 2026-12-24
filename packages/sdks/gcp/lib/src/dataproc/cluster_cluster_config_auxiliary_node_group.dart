// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_cluster_config_auxiliary_node_group_node_group.dart';

class const ClusterClusterConfigAuxiliaryNodeGroup({
  /// A node group ID. Generated if not specified. The ID must contain only letters (a-z, A-Z), numbers (0-9), underscores (_), and hyphens (-). Cannot begin or end with underscore or hyphen. Must consist of from 3 to 33 characters.
  final pulumi.Input<String?>? nodeGroupId,

  /// Node group configuration.
  required final pulumi.Input<
    List<ClusterClusterConfigAuxiliaryNodeGroupNodeGroup>
  >
  nodeGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeGroupId': ?nodeGroupId,
      'nodeGroups':
          pulumi.Input.mapInputValue<
            List<ClusterClusterConfigAuxiliaryNodeGroupNodeGroup>,
            List<Map<String, dynamic>>
          >(
            nodeGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterClusterConfigAuxiliaryNodeGroupNodeGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeGroupId: pulumi.decodeOptionalInput(
        map['nodeGroupId'],
        pulumi.decodeString,
      ),
      nodeGroups: pulumi.decodeInput(
        map['nodeGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterClusterConfigAuxiliaryNodeGroupNodeGroup.fromMap,
        ),
      ),
    );
  }
}
