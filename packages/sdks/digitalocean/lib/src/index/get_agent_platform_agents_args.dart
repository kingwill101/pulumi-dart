// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_agents_filter.dart';
import 'get_agent_platform_agents_sort.dart';

/// {@template pulumi_index_get_agent_platform_agents_get_agent_platform_agents_args_doc}
/// Arguments for getAgentPlatformAgents.
/// {@endtemplate}
/// {@macro pulumi_index_get_agent_platform_agents_get_agent_platform_agents_args_doc}
class const GetAgentPlatformAgentsArgs({
  final pulumi.Input<List<GetAgentPlatformAgentsFilter>?>? filters,
  final pulumi.Input<bool?>? onlyDeployed,
  final pulumi.Input<List<GetAgentPlatformAgentsSort>?>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'onlyDeployed': ?onlyDeployed,
      'sorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentsSort>,
            List<Map<String, dynamic>>
          >(
            sorts,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentsSort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentsFilter.fromMap,
        ),
      ),
      onlyDeployed: pulumi.decodeOptionalInput(
        map['onlyDeployed'],
        pulumi.decodeBool,
      ),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) =>
            pulumi.decodeObjectList(value, GetAgentPlatformAgentsSort.fromMap),
      ),
    );
  }
}
