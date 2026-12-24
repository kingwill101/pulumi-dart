// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_remote_a2a_agent_a2a_config_agent_card_skill.dart';
import 'agent_remote_a2a_agent_a2a_config_agent_card_supported_interface.dart';

class const AgentRemoteA2aAgentA2aConfigAgentCard({
  /// A description of the agent's domain of action/solution space.
  required final pulumi.Input<String> description,

  /// A human-readable name for the agent.
  required final pulumi.Input<String> name,

  /// Skills represent a unit of ability an agent can perform. This may
  /// somewhat abstract but represents a more focused set of actions that the
  /// agent is highly likely to succeed at.
  /// Structure is documented below.
  required final pulumi.Input<List<AgentRemoteA2aAgentA2aConfigAgentCardSkill>>
  skills,

  /// Ordered list of supported interfaces. The first entry is preferred.
  /// Structure is documented below.
  required final pulumi.Input<
    List<AgentRemoteA2aAgentA2aConfigAgentCardSupportedInterface>
  >
  supportedInterfaces,

  /// The version of the agent.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'name': name,
      'skills':
          pulumi.Input.mapInputValue<
            List<AgentRemoteA2aAgentA2aConfigAgentCardSkill>,
            List<Map<String, dynamic>>
          >(
            skills,
            (value) =>
                pulumi.Input.encodeList<
                  AgentRemoteA2aAgentA2aConfigAgentCardSkill,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'supportedInterfaces':
          pulumi.Input.mapInputValue<
            List<AgentRemoteA2aAgentA2aConfigAgentCardSupportedInterface>,
            List<Map<String, dynamic>>
          >(
            supportedInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  AgentRemoteA2aAgentA2aConfigAgentCardSupportedInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      skills: pulumi.decodeInput(
        map['skills'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentRemoteA2aAgentA2aConfigAgentCardSkill.fromMap,
        ),
      ),
      supportedInterfaces: pulumi.decodeInput(
        map['supportedInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentRemoteA2aAgentA2aConfigAgentCardSupportedInterface.fromMap,
        ),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
