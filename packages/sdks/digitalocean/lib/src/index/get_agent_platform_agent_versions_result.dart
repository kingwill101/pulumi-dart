// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_agent_versions_agent_version.dart';
import 'get_agent_platform_agent_versions_filter.dart';
import 'get_agent_platform_agent_versions_sort.dart';

/// Result data returned by getAgentPlatformAgentVersions.
class const GetAgentPlatformAgentVersionsResult({
  final String? agentId,
  final List<GetAgentPlatformAgentVersionsAgentVersion>? agentVersions,
  final List<GetAgentPlatformAgentVersionsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetAgentPlatformAgentVersionsSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': ?agentId,
      'agentVersions': ?switch (agentVersions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformAgentVersionsAgentVersion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformAgentVersionsFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformAgentVersionsSort,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeOptional(map['agentId'], pulumi.decodeString),
      agentVersions: pulumi.decodeOptional(
        map['agentVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentVersionsAgentVersion.fromMap,
        ),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentVersionsFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentVersionsSort.fromMap,
        ),
      ),
    );
  }
}
