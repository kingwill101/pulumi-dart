// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_moq_relays_result.dart';

/// Result data returned by getMoqRelays.
class const GetMoqRelaysInvokeResult({
  /// Cloudflare account identifier.
  final String? accountId,

  /// Sort order by `created`. When true, results are returned oldest-first
  /// (ascending); otherwise newest-first (descending, the default).
  final bool? asc,

  /// Cursor for pagination. Returns relays created strictly after this
  /// RFC 3339 timestamp (typically the `created` value of the last item
  /// on the current page, to fetch the next page).
  final String? createdAfter,

  /// Cursor for pagination. Returns relays created strictly before this
  /// RFC 3339 timestamp (typically the `created` value of the first item
  /// on the current page, to fetch the previous page).
  final String? createdBefore,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Maximum number of relays to return per page. Values above the maximum are
  /// clamped to it rather than rejected.
  final int? perPage,

  /// The items returned by the data source
  final List<GetMoqRelaysResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'asc': ?asc,
      'createdAfter': ?createdAfter,
      'createdBefore': ?createdBefore,
      'maxItems': ?maxItems,
      'perPage': ?perPage,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetMoqRelaysResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      asc: pulumi.decodeOptional(map['asc'], pulumi.decodeBool),
      createdAfter: pulumi.decodeOptional(
        map['createdAfter'],
        pulumi.decodeString,
      ),
      createdBefore: pulumi.decodeOptional(
        map['createdBefore'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      perPage: pulumi.decodeOptional(map['perPage'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(value, GetMoqRelaysResult.fromMap),
      ),
    );
  }
}
