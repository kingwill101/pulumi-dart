// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_flow_definition_node_configuration_condition_condition.dart';

class const AgentFlowDefinitionNodeConfigurationCondition({
  /// List of conditions. See `definition.node.configuration.condition.condition` Block for details.
  final pulumi.Input<
    List<AgentFlowDefinitionNodeConfigurationConditionCondition>?
  >?
  conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentFlowDefinitionNodeConfigurationConditionCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  AgentFlowDefinitionNodeConfigurationConditionCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentFlowDefinitionNodeConfigurationConditionCondition.fromMap,
        ),
      ),
    );
  }
}
