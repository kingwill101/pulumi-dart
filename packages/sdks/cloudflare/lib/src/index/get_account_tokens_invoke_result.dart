// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_tokens_result.dart';

/// Result data returned by getAccountTokens.
class const GetAccountTokensInvokeResult({
  /// Account identifier tag.
  final String? accountId,

  /// Direction to order results.
  /// Available values: "asc", "desc".
  final String? direction,

  /// When true, includes recently-expired tokens in the response.
  final bool? includeExpired,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The items returned by the data source
  final List<GetAccountTokensResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'includeExpired': ?includeExpired,
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAccountTokensResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      includeExpired: pulumi.decodeOptional(
        map['includeExpired'],
        pulumi.decodeBool,
      ),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetAccountTokensResult.fromMap),
      ),
    );
  }
}
