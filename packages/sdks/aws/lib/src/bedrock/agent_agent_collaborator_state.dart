// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_agent_collaborator_agent_descriptor.dart';
import 'agent_agent_collaborator_timeouts.dart';

/// Input properties used for looking up and filtering AgentAgentCollaborator resources.
class const AgentAgentCollaboratorState({
  /// Agent descriptor for the agent collaborator. See `agentDescriptor` Block for details.
  final pulumi.Input<AgentAgentCollaboratorAgentDescriptor?>? agentDescriptor,

  /// ID of the agent to associate the collaborator with.
  final pulumi.Input<String?>? agentId,

  /// Version of the agent to associate the collaborator with. Defaults to `DRAFT`.
  final pulumi.Input<String?>? agentVersion,

  /// Instruction to give the collaborator.
  final pulumi.Input<String?>? collaborationInstruction,

  /// ID of the Agent Collaborator.
  final pulumi.Input<String?>? collaboratorId,

  /// Name of this collaborator.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? collaboratorName,

  /// Whether to prepare the agent after creation or modification. Defaults to `true`.
  final pulumi.Input<bool?>? prepareAgent,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configure relaying the history to the collaborator.
  final pulumi.Input<String?>? relayConversationHistory,
  final pulumi.Input<AgentAgentCollaboratorTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentDescriptor':
          ?pulumi.Input.mapOptionalInputValue<
            AgentAgentCollaboratorAgentDescriptor,
            Map<String, dynamic>
          >(agentDescriptor, (value) => value.toMap()),
      'agentId': ?agentId,
      'agentVersion': ?agentVersion,
      'collaborationInstruction': ?collaborationInstruction,
      'collaboratorId': ?collaboratorId,
      'collaboratorName': ?collaboratorName,
      'prepareAgent': ?prepareAgent,
      'region': ?region,
      'relayConversationHistory': ?relayConversationHistory,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentAgentCollaboratorTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentDescriptor: pulumi.decodeOptionalObjectInput(
        map['agentDescriptor'],
        AgentAgentCollaboratorAgentDescriptor.fromMap,
      ),
      agentId: pulumi.decodeOptionalInput(map['agentId'], pulumi.decodeString),
      agentVersion: pulumi.decodeOptionalInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      collaborationInstruction: pulumi.decodeOptionalInput(
        map['collaborationInstruction'],
        pulumi.decodeString,
      ),
      collaboratorId: pulumi.decodeOptionalInput(
        map['collaboratorId'],
        pulumi.decodeString,
      ),
      collaboratorName: pulumi.decodeOptionalInput(
        map['collaboratorName'],
        pulumi.decodeString,
      ),
      prepareAgent: pulumi.decodeOptionalInput(
        map['prepareAgent'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      relayConversationHistory: pulumi.decodeOptionalInput(
        map['relayConversationHistory'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentAgentCollaboratorTimeouts.fromMap,
      ),
    );
  }
}
