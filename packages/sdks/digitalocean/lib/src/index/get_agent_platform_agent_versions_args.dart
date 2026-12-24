// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_agent_versions_filter.dart';
import 'get_agent_platform_agent_versions_sort.dart';

/// {@template pulumi_index_get_agent_platform_agent_versions_get_agent_platform_agent_versions_args_doc}
/// Arguments for getAgentPlatformAgentVersions.
/// {@endtemplate}
/// {@macro pulumi_index_get_agent_platform_agent_versions_get_agent_platform_agent_versions_args_doc}
class const GetAgentPlatformAgentVersionsArgs({
  required final pulumi.Input<String> agentId,
  final pulumi.Input<List<GetAgentPlatformAgentVersionsFilter>?>? filters,
  final pulumi.Input<List<GetAgentPlatformAgentVersionsSort>?>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': agentId,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentVersionsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentVersionsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformAgentVersionsSort>,
            List<Map<String, dynamic>>
          >(
            sorts,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformAgentVersionsSort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentVersionsFilter.fromMap,
        ),
      ),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformAgentVersionsSort.fromMap,
        ),
      ),
    );
  }
}
