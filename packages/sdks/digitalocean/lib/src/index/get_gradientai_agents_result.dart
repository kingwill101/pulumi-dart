// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_agents_agent.dart';
import 'get_gradientai_agents_filter.dart';
import 'get_gradientai_agents_sort.dart';

/// Result data returned by getGradientaiAgents.
class const GetGradientaiAgentsResult({
  final List<GetGradientaiAgentsAgent>? agents,
  final List<GetGradientaiAgentsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? onlyDeployed,
  final List<GetGradientaiAgentsSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agents': ?switch (agents) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentsAgent,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentsFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'onlyDeployed': ?onlyDeployed,
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiAgentsSort,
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
            pulumi.decodeObjectList(value, GetGradientaiAgentsAgent.fromMap),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiAgentsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      onlyDeployed: pulumi.decodeOptional(
        map['onlyDeployed'],
        pulumi.decodeBool,
      ),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) =>
            pulumi.decodeObjectList(value, GetGradientaiAgentsSort.fromMap),
      ),
    );
  }
}
