// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_agent_alias_routing_configuration.dart';
import 'agent_agent_alias_timeouts.dart';

/// Input properties used for looking up and filtering AgentAgentAlias resources.
class const AgentAgentAliasState({
  /// ARN of the alias.
  final pulumi.Input<String?>? agentAliasArn,

  /// Unique identifier of the alias.
  final pulumi.Input<String?>? agentAliasId,

  /// Name of the alias.
  final pulumi.Input<String?>? agentAliasName,

  /// Identifier of the agent to create an alias for.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? agentId,

  /// Description of the alias.
  final pulumi.Input<String?>? description,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Details about the routing configuration of the alias. See `routingConfiguration` Block for details.
  final pulumi.Input<List<AgentAgentAliasRoutingConfiguration>?>?
  routingConfigurations,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<AgentAgentAliasTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentAliasArn': ?agentAliasArn,
      'agentAliasId': ?agentAliasId,
      'agentAliasName': ?agentAliasName,
      'agentId': ?agentId,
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
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentAgentAliasTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentAliasArn: pulumi.decodeOptionalInput(
        map['agentAliasArn'],
        pulumi.decodeString,
      ),
      agentAliasId: pulumi.decodeOptionalInput(
        map['agentAliasId'],
        pulumi.decodeString,
      ),
      agentAliasName: pulumi.decodeOptionalInput(
        map['agentAliasName'],
        pulumi.decodeString,
      ),
      agentId: pulumi.decodeOptionalInput(map['agentId'], pulumi.decodeString),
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
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentAgentAliasTimeouts.fromMap,
      ),
    );
  }
}
