// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_openai_api_keys_filter.dart';
import 'get_agent_platform_openai_api_keys_sort.dart';

/// {@template pulumi_index_get_agent_platform_openai_api_keys_get_agent_platform_openai_api_keys_args_doc}
/// Arguments for getAgentPlatformOpenaiApiKeys.
/// {@endtemplate}
/// {@macro pulumi_index_get_agent_platform_openai_api_keys_get_agent_platform_openai_api_keys_args_doc}
class const GetAgentPlatformOpenaiApiKeysArgs({
  final pulumi.Input<List<GetAgentPlatformOpenaiApiKeysFilter>?>? filters,
  final pulumi.Input<List<GetAgentPlatformOpenaiApiKeysSort>?>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformOpenaiApiKeysFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformOpenaiApiKeysFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformOpenaiApiKeysSort>,
            List<Map<String, dynamic>>
          >(
            sorts,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformOpenaiApiKeysSort,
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
          GetAgentPlatformOpenaiApiKeysFilter.fromMap,
        ),
      ),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformOpenaiApiKeysSort.fromMap,
        ),
      ),
    );
  }
}
