// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_remote_a2a_agent_a2a_config_agent_card.dart';
import 'agent_remote_a2a_agent_a2a_config_api_authentication.dart';

class const AgentRemoteA2aAgentA2aConfig({
  /// The full agent card defined inline.
  final pulumi.Input<AgentRemoteA2aAgentA2aConfigAgentCard?>? agentCard,

  /// Reference to the agent in the Agent Registry.
  /// Format: 'projects/{project}/locations/{location}/agents/{agent}'
  final pulumi.Input<String?>? agentRegistry,

  /// Authentication configuration for calling the remote agent.
  /// Optional if the registry reference already handles authentication.
  final pulumi.Input<AgentRemoteA2aAgentA2aConfigApiAuthentication?>?
  apiAuthentication,

  /// If not empty, interactions with the remote A2A agent will use this context
  /// ID. This contextId field can refer to a session variable like
  /// '$context.variables.order_agent_session_id'.
  final pulumi.Input<String?>? contextId,

  /// Mapping of input variable names of remote agent to GECX variable names.
  final pulumi.Input<Map<String, String>?>? inputVariableMapping,

  /// Mapping of output variable names of remote agent to GECX variable names.
  final pulumi.Input<Map<String, String>?>? outputVariableMapping,

  /// Whether streaming is enabled for the remote agent.
  final pulumi.Input<bool?>? streamingEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentCard':
          ?pulumi.Input.mapOptionalInputValue<
            AgentRemoteA2aAgentA2aConfigAgentCard,
            Map<String, dynamic>
          >(agentCard, (value) => value.toMap()),
      'agentRegistry': ?agentRegistry,
      'apiAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            AgentRemoteA2aAgentA2aConfigApiAuthentication,
            Map<String, dynamic>
          >(apiAuthentication, (value) => value.toMap()),
      'contextId': ?contextId,
      'inputVariableMapping': ?inputVariableMapping,
      'outputVariableMapping': ?outputVariableMapping,
      'streamingEnabled': ?streamingEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentCard: pulumi.decodeOptionalObjectInput(
        map['agentCard'],
        AgentRemoteA2aAgentA2aConfigAgentCard.fromMap,
      ),
      agentRegistry: pulumi.decodeOptionalInput(
        map['agentRegistry'],
        pulumi.decodeString,
      ),
      apiAuthentication: pulumi.decodeOptionalObjectInput(
        map['apiAuthentication'],
        AgentRemoteA2aAgentA2aConfigApiAuthentication.fromMap,
      ),
      contextId: pulumi.decodeOptionalInput(
        map['contextId'],
        pulumi.decodeString,
      ),
      inputVariableMapping: pulumi.decodeOptionalInput(
        map['inputVariableMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      outputVariableMapping: pulumi.decodeOptionalInput(
        map['outputVariableMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      streamingEnabled: pulumi.decodeOptionalInput(
        map['streamingEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
