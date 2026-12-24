// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_tokens_result.dart';

/// Result data returned by getApiTokens.
class const GetApiTokensInvokeResult({
  /// Direction to order results.
  /// Available values: "asc", "desc".
  final String? direction,

  /// When true, includes recently-expired tokens in the response.
  final bool? includeExpired,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The items returned by the data source
  final List<GetApiTokensResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': ?direction,
      'includeExpired': ?includeExpired,
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetApiTokensResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      includeExpired: pulumi.decodeOptional(
        map['includeExpired'],
        pulumi.decodeBool,
      ),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(value, GetApiTokensResult.fromMap),
      ),
    );
  }
}
