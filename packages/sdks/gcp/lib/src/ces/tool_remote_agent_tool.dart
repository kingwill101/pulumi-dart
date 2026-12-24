// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_remote_agent_tool_agent_card.dart';
import 'tool_remote_agent_tool_api_authentication.dart';

class const ToolRemoteAgentTool({
  /// (Output)
  /// The agent card of the remote agent that this tool invokes.
  /// Structure is documented below.
  final pulumi.Input<List<ToolRemoteAgentToolAgentCard>?>? agentCards,

  /// (Output)
  /// Authentication information required for calling the remote agent.
  /// Structure is documented below.
  final pulumi.Input<List<ToolRemoteAgentToolApiAuthentication>?>?
  apiAuthentications,

  /// (Output)
  /// The description of the system tool.
  final pulumi.Input<String?>? description,

  /// (Output)
  /// Mapping of input variable names of remote agent to GECX variable names.
  final pulumi.Input<Map<String, String>?>? inputVariableMapping,

  /// (Output)
  /// The name of the system tool.
  final pulumi.Input<String?>? name,

  /// (Output)
  /// Mapping of output variable names of remote agent to GECX variable names.
  final pulumi.Input<Map<String, String>?>? outputVariableMapping,

  /// (Output)
  /// When enabled, the interaction between the CXAS app and the remote agent
  /// will share the same context. If the remote agent returns a context_id, it
  /// will be persisted for the entirety of the session for this remote agent
  /// tool.
  final pulumi.Input<bool?>? statefulAgent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentCards':
          ?pulumi.Input.mapOptionalInputValue<
            List<ToolRemoteAgentToolAgentCard>,
            List<Map<String, dynamic>>
          >(
            agentCards,
            (value) =>
                pulumi.Input.encodeList<
                  ToolRemoteAgentToolAgentCard,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiAuthentications':
          ?pulumi.Input.mapOptionalInputValue<
            List<ToolRemoteAgentToolApiAuthentication>,
            List<Map<String, dynamic>>
          >(
            apiAuthentications,
            (value) =>
                pulumi.Input.encodeList<
                  ToolRemoteAgentToolApiAuthentication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'inputVariableMapping': ?inputVariableMapping,
      'name': ?name,
      'outputVariableMapping': ?outputVariableMapping,
      'statefulAgent': ?statefulAgent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentCards: pulumi.decodeOptionalInput(
        map['agentCards'],
        (value) => pulumi.decodeObjectList(
          value,
          ToolRemoteAgentToolAgentCard.fromMap,
        ),
      ),
      apiAuthentications: pulumi.decodeOptionalInput(
        map['apiAuthentications'],
        (value) => pulumi.decodeObjectList(
          value,
          ToolRemoteAgentToolApiAuthentication.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      inputVariableMapping: pulumi.decodeOptionalInput(
        map['inputVariableMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputVariableMapping: pulumi.decodeOptionalInput(
        map['outputVariableMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      statefulAgent: pulumi.decodeOptionalInput(
        map['statefulAgent'],
        pulumi.decodeBool,
      ),
    );
  }
}
