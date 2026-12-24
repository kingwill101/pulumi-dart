// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_models_filter.dart';
import 'get_agent_platform_models_sort.dart';

/// {@template pulumi_index_get_agent_platform_models_get_agent_platform_models_args_doc}
/// Arguments for getAgentPlatformModels.
/// {@endtemplate}
/// {@macro pulumi_index_get_agent_platform_models_get_agent_platform_models_args_doc}
class const GetAgentPlatformModelsArgs({
  final pulumi.Input<List<GetAgentPlatformModelsFilter>?>? filters,
  final pulumi.Input<List<GetAgentPlatformModelsSort>?>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformModelsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformModelsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformModelsSort>,
            List<Map<String, dynamic>>
          >(
            sorts,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformModelsSort,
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
          GetAgentPlatformModelsFilter.fromMap,
        ),
      ),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) =>
            pulumi.decodeObjectList(value, GetAgentPlatformModelsSort.fromMap),
      ),
    );
  }
}
