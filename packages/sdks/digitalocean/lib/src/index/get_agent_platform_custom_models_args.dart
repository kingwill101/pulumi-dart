// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_custom_models_filter.dart';
import 'get_agent_platform_custom_models_sort.dart';

/// {@template pulumi_index_get_agent_platform_custom_models_get_agent_platform_custom_models_args_doc}
/// Arguments for getAgentPlatformCustomModels.
/// {@endtemplate}
/// {@macro pulumi_index_get_agent_platform_custom_models_get_agent_platform_custom_models_args_doc}
class const GetAgentPlatformCustomModelsArgs({
  final pulumi.Input<List<GetAgentPlatformCustomModelsFilter>?>? filters,
  final pulumi.Input<List<GetAgentPlatformCustomModelsSort>?>? sorts,
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformCustomModelsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformCustomModelsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformCustomModelsSort>,
            List<Map<String, dynamic>>
          >(
            sorts,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformCustomModelsSort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformCustomModelsFilter.fromMap,
        ),
      ),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformCustomModelsSort.fromMap,
        ),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
