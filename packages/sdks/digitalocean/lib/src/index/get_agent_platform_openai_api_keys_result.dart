// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_openai_api_keys_filter.dart';
import 'get_agent_platform_openai_api_keys_openai_api_key.dart';
import 'get_agent_platform_openai_api_keys_sort.dart';

/// Result data returned by getAgentPlatformOpenaiApiKeys.
class const GetAgentPlatformOpenaiApiKeysResult({
  final List<GetAgentPlatformOpenaiApiKeysFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetAgentPlatformOpenaiApiKeysOpenaiApiKey>? openaiApiKeys,
  final List<GetAgentPlatformOpenaiApiKeysSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformOpenaiApiKeysFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'openaiApiKeys': ?switch (openaiApiKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformOpenaiApiKeysOpenaiApiKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAgentPlatformOpenaiApiKeysSort,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformOpenaiApiKeysFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      openaiApiKeys: pulumi.decodeOptional(
        map['openaiApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformOpenaiApiKeysOpenaiApiKey.fromMap,
        ),
      ),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformOpenaiApiKeysSort.fromMap,
        ),
      ),
    );
  }
}
