// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_flow_definition_connection_configuration.dart';

class const AgentFlowDefinitionConnection({
  /// Configurations for the node. See `definition.node.configuration` Block for details.
  final pulumi.Input<AgentFlowDefinitionConnectionConfiguration?>?
  configuration,

  /// Name for the flow.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> name,

  /// Node that the connection starts at.
  required final pulumi.Input<String> source,

  /// Node that the connection ends at.
  required final pulumi.Input<String> target,

  /// Data type of the output. If the output doesn't match this type at runtime, a validation error is thrown.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionConnectionConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'name': name,
      'source': source,
      'target': target,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        AgentFlowDefinitionConnectionConfiguration.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
