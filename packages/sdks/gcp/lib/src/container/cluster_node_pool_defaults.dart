// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_node_pool_defaults_node_config_defaults.dart';

class const ClusterNodePoolDefaults({
  /// Subset of NodeConfig message that has defaults. Structure is documented below.
  final pulumi.Input<ClusterNodePoolDefaultsNodeConfigDefaults?>?
  nodeConfigDefaults,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeConfigDefaults':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodePoolDefaultsNodeConfigDefaults,
            Map<String, dynamic>
          >(nodeConfigDefaults, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeConfigDefaults: pulumi.decodeOptionalObjectInput(
        map['nodeConfigDefaults'],
        ClusterNodePoolDefaultsNodeConfigDefaults.fromMap,
      ),
    );
  }
}
