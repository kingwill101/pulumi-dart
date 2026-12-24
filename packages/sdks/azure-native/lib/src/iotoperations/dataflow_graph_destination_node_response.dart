// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_graph_destination_node_settings_response.dart';

/// DataflowGraph destination node properties.
class const DataflowGraphDestinationNodeResponse({
  /// Destination configuration.
  required final pulumi.Input<DataflowGraphDestinationNodeSettingsResponse>
  destinationSettings,

  /// Name of the node.
  required final pulumi.Input<String> name,

  /// DataflowGraph node types.
  /// Expected value is 'Destination'.
  required final pulumi.Input<String> nodeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationSettings':
          pulumi.Input.mapInputValue<
            DataflowGraphDestinationNodeSettingsResponse,
            Map<String, dynamic>
          >(destinationSettings, (value) => value.toMap()),
      'name': name,
      'nodeType': nodeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationSettings: pulumi.decodeObjectInput(
        map['destinationSettings'],
        DataflowGraphDestinationNodeSettingsResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nodeType: pulumi.decodeInput(map['nodeType'], pulumi.decodeString),
    );
  }
}
