// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_graph_source_settings.dart';

/// DataflowGraph source node properties.
class const DataflowGraphSourceNode({
  /// Name of the node.
  required final pulumi.Input<String> name,

  /// DataflowGraph node types.
  /// Expected value is 'Source'.
  required final pulumi.Input<String> nodeType,

  /// Source configuration.
  required final pulumi.Input<DataflowGraphSourceSettings> sourceSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'nodeType': nodeType,
      'sourceSettings':
          pulumi.Input.mapInputValue<
            DataflowGraphSourceSettings,
            Map<String, dynamic>
          >(sourceSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nodeType: pulumi.decodeInput(map['nodeType'], pulumi.decodeString),
      sourceSettings: pulumi.decodeObjectInput(
        map['sourceSettings'],
        DataflowGraphSourceSettings.fromMap,
      ),
    );
  }
}
