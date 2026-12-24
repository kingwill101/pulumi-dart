// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_config_defaults_response_container_v1beta1.dart';

/// Subset of Nodepool message that has defaults.
class const NodePoolDefaultsResponseContainerV1beta1({
  /// Subset of NodeConfig message that has defaults.
  required final pulumi.Input<NodeConfigDefaultsResponseContainerV1beta1>
  nodeConfigDefaults,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeConfigDefaults':
          pulumi.Input.mapInputValue<
            NodeConfigDefaultsResponseContainerV1beta1,
            Map<String, dynamic>
          >(nodeConfigDefaults, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeConfigDefaults: pulumi.decodeObjectInput(
        map['nodeConfigDefaults'],
        NodeConfigDefaultsResponseContainerV1beta1.fromMap,
      ),
    );
  }
}
