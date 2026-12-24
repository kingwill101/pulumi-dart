// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_agent_runtime_endpoint_timeouts.dart';

/// {@template pulumi_bedrock_agentcore_agent_runtime_endpoint_agentcore_agent_runtime_endpoint_args_doc}
/// The set of arguments for AgentcoreAgentRuntimeEndpoint.
/// {@endtemplate}
/// {@macro pulumi_bedrock_agentcore_agent_runtime_endpoint_agentcore_agent_runtime_endpoint_args_doc}
class const AgentcoreAgentRuntimeEndpointArgs({
  /// ID of the agent runtime this endpoint belongs to.
  required final pulumi.Input<String> agentRuntimeId,

  /// Version of the agent runtime to use for this endpoint.
  final pulumi.Input<String?>? agentRuntimeVersion,

  /// Description of the agent runtime endpoint.
  final pulumi.Input<String?>? description,

  /// Name of the agent runtime endpoint.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<AgentcoreAgentRuntimeEndpointTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentRuntimeId': agentRuntimeId,
      'agentRuntimeVersion': ?agentRuntimeVersion,
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreAgentRuntimeEndpointTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentRuntimeId: pulumi.decodeInput(
        map['agentRuntimeId'],
        pulumi.decodeString,
      ),
      agentRuntimeVersion: pulumi.decodeOptionalInput(
        map['agentRuntimeVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentcoreAgentRuntimeEndpointTimeouts.fromMap,
      ),
    );
  }
}
