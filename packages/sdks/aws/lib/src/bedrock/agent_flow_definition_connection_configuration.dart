// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_flow_definition_connection_configuration_conditional.dart';
import 'agent_flow_definition_connection_configuration_data.dart';

class const AgentFlowDefinitionConnectionConfiguration({
  /// Configuration of a connection originating from a Condition node. See `definition.connection.configuration.conditional` Block for details.
  final pulumi.Input<AgentFlowDefinitionConnectionConfigurationConditional?>?
  conditional,

  /// Configuration of a connection originating from a node that isn't a Condition node. See `definition.connection.configuration.data` Block for details.
  final pulumi.Input<AgentFlowDefinitionConnectionConfigurationData?>? data,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditional':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionConnectionConfigurationConditional,
            Map<String, dynamic>
          >(conditional, (value) => value.toMap()),
      'data':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionConnectionConfigurationData,
            Map<String, dynamic>
          >(data, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditional: pulumi.decodeOptionalObjectInput(
        map['conditional'],
        AgentFlowDefinitionConnectionConfigurationConditional.fromMap,
      ),
      data: pulumi.decodeOptionalObjectInput(
        map['data'],
        AgentFlowDefinitionConnectionConfigurationData.fromMap,
      ),
    );
  }
}
