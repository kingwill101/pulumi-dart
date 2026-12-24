// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dedicated_inference_tokens_filter.dart';
import 'get_dedicated_inference_tokens_sort.dart';
import 'get_dedicated_inference_tokens_token.dart';

/// Result data returned by getDedicatedInferenceTokens.
class const GetDedicatedInferenceTokensResult({
  final String? dedicatedInferenceId,
  final List<GetDedicatedInferenceTokensFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetDedicatedInferenceTokensSort>? sorts,

  /// A list of tokens satisfying any `filter` and `sort` criteria. Each element contains:
  final List<GetDedicatedInferenceTokensToken>? tokens,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dedicatedInferenceId': ?dedicatedInferenceId,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDedicatedInferenceTokensFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDedicatedInferenceTokensSort,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tokens': ?switch (tokens) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDedicatedInferenceTokensToken,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dedicatedInferenceId: pulumi.decodeOptional(
        map['dedicatedInferenceId'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferenceTokensFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferenceTokensSort.fromMap,
        ),
      ),
      tokens: pulumi.decodeOptional(
        map['tokens'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferenceTokensToken.fromMap,
        ),
      ),
    );
  }
}
