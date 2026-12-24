// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_config_defaults_response.dart';

/// Subset of Nodepool message that has defaults.
class const NodePoolDefaultsResponse({
  /// Subset of NodeConfig message that has defaults.
  required final pulumi.Input<NodeConfigDefaultsResponse> nodeConfigDefaults,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeConfigDefaults':
          pulumi.Input.mapInputValue<
            NodeConfigDefaultsResponse,
            Map<String, dynamic>
          >(nodeConfigDefaults, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeConfigDefaults: pulumi.decodeObjectInput(
        map['nodeConfigDefaults'],
        NodeConfigDefaultsResponse.fromMap,
      ),
    );
  }
}
