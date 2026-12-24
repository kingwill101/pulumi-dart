// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_pool_node_config_linux_node_config_custom_node_init_init_script.dart';

class const NodePoolNodeConfigLinuxNodeConfigCustomNodeInit({
  /// The init script configuration.
  final pulumi.Input<
    NodePoolNodeConfigLinuxNodeConfigCustomNodeInitInitScript?
  >?
  initScript,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initScript':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigLinuxNodeConfigCustomNodeInitInitScript,
            Map<String, dynamic>
          >(initScript, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initScript: pulumi.decodeOptionalObjectInput(
        map['initScript'],
        NodePoolNodeConfigLinuxNodeConfigCustomNodeInitInitScript.fromMap,
      ),
    );
  }
}
