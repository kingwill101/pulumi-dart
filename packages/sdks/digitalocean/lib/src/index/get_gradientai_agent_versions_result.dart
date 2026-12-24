// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_agent_versions_agent_version.dart';
import 'get_gradientai_agent_versions_filter.dart';
import 'get_gradientai_agent_versions_sort.dart';

/// Result data returned by getGradientaiAgentVersions.
class const GetGradientaiAgentVersionsResult({
  final String? agentId,
  final List<GetGradientaiAgentVersionsAgentVersion>? agentVersions,
  final List<GetGradientaiAgentVersionsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetGradientaiAgentVersionsSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': ?agentId,
      'agentVersions': ?switch (agentVersions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentVersionsAgentVersion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentVersionsFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentVersionsSort,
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
          GetGradientaiAgentVersionsAgentVersion.fromMap,
        ),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentVersionsFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentVersionsSort.fromMap,
        ),
      ),
    );
  }
}
