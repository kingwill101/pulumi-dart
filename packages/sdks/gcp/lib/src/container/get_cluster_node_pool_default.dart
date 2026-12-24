// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_default_node_config_default.dart';

class const GetClusterNodePoolDefault({
  /// Subset of NodeConfig message that has defaults.
  required final pulumi.Input<List<GetClusterNodePoolDefaultNodeConfigDefault>>
  nodeConfigDefaults,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeConfigDefaults':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolDefaultNodeConfigDefault>,
            List<Map<String, dynamic>>
          >(
            nodeConfigDefaults,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolDefaultNodeConfigDefault,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeConfigDefaults: pulumi.decodeInput(
        map['nodeConfigDefaults'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolDefaultNodeConfigDefault.fromMap,
        ),
      ),
    );
  }
}
