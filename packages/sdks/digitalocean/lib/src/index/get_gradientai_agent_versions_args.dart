// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_agent_versions_filter.dart';
import 'get_gradientai_agent_versions_sort.dart';

/// {@template pulumi_index_get_gradientai_agent_versions_get_gradientai_agent_versions_args_doc}
/// Arguments for getGradientaiAgentVersions.
/// {@endtemplate}
/// {@macro pulumi_index_get_gradientai_agent_versions_get_gradientai_agent_versions_args_doc}
class const GetGradientaiAgentVersionsArgs({
  required final pulumi.Input<String> agentId,
  final pulumi.Input<List<GetGradientaiAgentVersionsFilter>?>? filters,
  final pulumi.Input<List<GetGradientaiAgentVersionsSort>?>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': agentId,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentVersionsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentVersionsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetGradientaiAgentVersionsSort>,
            List<Map<String, dynamic>>
          >(
            sorts,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiAgentVersionsSort,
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
          GetGradientaiAgentVersionsFilter.fromMap,
        ),
      ),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiAgentVersionsSort.fromMap,
        ),
      ),
    );
  }
}
