// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_openai_api_keys_filter.dart';
import 'get_gradientai_openai_api_keys_openai_api_key.dart';
import 'get_gradientai_openai_api_keys_sort.dart';

/// Result data returned by getGradientaiOpenaiApiKeys.
class const GetGradientaiOpenaiApiKeysResult({
  final List<GetGradientaiOpenaiApiKeysFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetGradientaiOpenaiApiKeysOpenaiApiKey>? openaiApiKeys,
  final List<GetGradientaiOpenaiApiKeysSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiOpenaiApiKeysFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'openaiApiKeys': ?switch (openaiApiKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiOpenaiApiKeysOpenaiApiKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiOpenaiApiKeysSort,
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
          GetGradientaiOpenaiApiKeysFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      openaiApiKeys: pulumi.decodeOptional(
        map['openaiApiKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiOpenaiApiKeysOpenaiApiKey.fromMap,
        ),
      ),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiOpenaiApiKeysSort.fromMap,
        ),
      ),
    );
  }
}
