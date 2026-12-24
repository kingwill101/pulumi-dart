// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_agent_alias_routing_configuration.dart';
import 'agent_agent_alias_timeouts.dart';

/// {@template pulumi_bedrock_agent_agent_alias_agent_agent_alias_args_doc}
/// The set of arguments for AgentAgentAlias.
/// {@endtemplate}
/// {@macro pulumi_bedrock_agent_agent_alias_agent_agent_alias_args_doc}
class const AgentAgentAliasArgs({
  /// Name of the alias.
  required final pulumi.Input<String> agentAliasName,

  /// Identifier of the agent to create an alias for.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> agentId,

  /// Description of the alias.
  final pulumi.Input<String?>? description,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Details about the routing configuration of the alias. See `routingConfiguration` Block for details.
  final pulumi.Input<List<AgentAgentAliasRoutingConfiguration>?>?
  routingConfigurations,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<AgentAgentAliasTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentAliasName': agentAliasName,
      'agentId': agentId,
      'description': ?description,
      'region': ?region,
      'routingConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentAgentAliasRoutingConfiguration>,
            List<Map<String, dynamic>>
          >(
            routingConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentAgentAliasRoutingConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentAgentAliasTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentAliasName: pulumi.decodeInput(
        map['agentAliasName'],
        pulumi.decodeString,
      ),
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routingConfigurations: pulumi.decodeOptionalInput(
        map['routingConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentAgentAliasRoutingConfiguration.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentAgentAliasTimeouts.fromMap,
      ),
    );
  }
}
