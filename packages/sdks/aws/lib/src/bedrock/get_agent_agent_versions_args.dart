// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_agent_versions_agent_version_summary.dart';

/// {@template pulumi_bedrock_get_agent_agent_versions_get_agent_agent_versions_args_doc}
/// Arguments for getAgentAgentVersions.
/// {@endtemplate}
/// {@macro pulumi_bedrock_get_agent_agent_versions_get_agent_agent_versions_args_doc}
class const GetAgentAgentVersionsArgs({
  /// Unique identifier of the agent.
  required final pulumi.Input<String> agentId,

  /// List of objects, each of which contains information about a version of the agent. See `agentVersionSummaries` Block.
  final pulumi.Input<List<GetAgentAgentVersionsAgentVersionSummary>?>?
  agentVersionSummaries,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': agentId,
      'agentVersionSummaries':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentAgentVersionsAgentVersionSummary>,
            List<Map<String, dynamic>>
          >(
            agentVersionSummaries,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentAgentVersionsAgentVersionSummary,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      agentVersionSummaries: pulumi.decodeOptionalInput(
        map['agentVersionSummaries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentAgentVersionsAgentVersionSummary.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
