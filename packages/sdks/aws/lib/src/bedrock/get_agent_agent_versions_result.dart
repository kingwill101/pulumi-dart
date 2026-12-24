// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_agent_versions_agent_version_summary.dart';

/// Result data returned by getAgentAgentVersions.
class const GetAgentAgentVersionsResult({
  final String? agentId,

  /// List of objects, each of which contains information about a version of the agent. See `agentVersionSummaries` Block.
  final List<GetAgentAgentVersionsAgentVersionSummary>? agentVersionSummaries,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': ?agentId,
      'agentVersionSummaries': ?switch (agentVersionSummaries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentAgentVersionsAgentVersionSummary,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeOptional(map['agentId'], pulumi.decodeString),
      agentVersionSummaries: pulumi.decodeOptional(
        map['agentVersionSummaries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentAgentVersionsAgentVersionSummary.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
