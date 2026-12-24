// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_node_config_linux_node_config_custom_node_init_init_script.dart';

class const GetClusterNodePoolNodeConfigLinuxNodeConfigCustomNodeInit({
  /// The init script configuration.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigLinuxNodeConfigCustomNodeInitInitScript>
  >
  initScripts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initScripts':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolNodeConfigLinuxNodeConfigCustomNodeInitInitScript
            >,
            List<Map<String, dynamic>>
          >(
            initScripts,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigLinuxNodeConfigCustomNodeInitInitScript,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initScripts: pulumi.decodeInput(
        map['initScripts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigLinuxNodeConfigCustomNodeInitInitScript
              .fromMap,
        ),
      ),
    );
  }
}
