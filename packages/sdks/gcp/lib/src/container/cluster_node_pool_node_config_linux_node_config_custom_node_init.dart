// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_node_pool_node_config_linux_node_config_custom_node_init_init_script.dart';

class const ClusterNodePoolNodeConfigLinuxNodeConfigCustomNodeInit({
  /// The init script configuration. Structure is documented below.
  final pulumi.Input<
    ClusterNodePoolNodeConfigLinuxNodeConfigCustomNodeInitInitScript?
  >?
  initScript,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initScript':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodePoolNodeConfigLinuxNodeConfigCustomNodeInitInitScript,
            Map<String, dynamic>
          >(initScript, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initScript: pulumi.decodeOptionalObjectInput(
        map['initScript'],
        ClusterNodePoolNodeConfigLinuxNodeConfigCustomNodeInitInitScript
            .fromMap,
      ),
    );
  }
}
