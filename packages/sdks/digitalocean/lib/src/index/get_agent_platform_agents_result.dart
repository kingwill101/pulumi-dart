// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_agents_agent.dart';
import 'get_agent_platform_agents_filter.dart';
import 'get_agent_platform_agents_sort.dart';

/// Result data returned by getAgentPlatformAgents.
class const GetAgentPlatformAgentsResult({
  final List<GetAgentPlatformAgentsAgent>? agents,
  final List<GetAgentPlatformAgentsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? onlyDeployed,
  final List<GetAgentPlatformAgentsSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agents': ?switch (agents) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformAgentsAgent,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformAgentsFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'onlyDeployed': ?onlyDeployed,
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformAgentsSort,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agents: pulumi.decodeOptional(
        map['agents'],
        (value) =>
            pulumi.decodeObjectList(value, GetAgentPlatformAgentsAgent.fromMap),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      onlyDeployed: pulumi.decodeOptional(
        map['onlyDeployed'],
        pulumi.decodeBool,
      ),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) =>
            pulumi.decodeObjectList(value, GetAgentPlatformAgentsSort.fromMap),
      ),
    );
  }
}
