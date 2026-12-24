// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_config_defaults.dart';

/// Subset of Nodepool message that has defaults.
class const NodePoolDefaults({
  /// Subset of NodeConfig message that has defaults.
  final pulumi.Input<NodeConfigDefaults?>? nodeConfigDefaults,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeConfigDefaults':
          ?pulumi.Input.mapOptionalInputValue<
            NodeConfigDefaults,
            Map<String, dynamic>
          >(nodeConfigDefaults, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeConfigDefaults: pulumi.decodeOptionalObjectInput(
        map['nodeConfigDefaults'],
        NodeConfigDefaults.fromMap,
      ),
    );
  }
}
