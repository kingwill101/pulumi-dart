// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_moq_relays_get_moq_relays_args_doc}
/// Arguments for getMoqRelays.
/// {@endtemplate}
/// {@macro pulumi_index_get_moq_relays_get_moq_relays_args_doc}
class const GetMoqRelaysArgs({
  /// Cloudflare account identifier.
  required final pulumi.Input<String> accountId,

  /// Sort order by `created`. When true, results are returned oldest-first
  /// (ascending); otherwise newest-first (descending, the default).
  final pulumi.Input<bool?>? asc,

  /// Cursor for pagination. Returns relays created strictly after this
  /// RFC 3339 timestamp (typically the `created` value of the last item
  /// on the current page, to fetch the next page).
  final pulumi.Input<String?>? createdAfter,

  /// Cursor for pagination. Returns relays created strictly before this
  /// RFC 3339 timestamp (typically the `created` value of the first item
  /// on the current page, to fetch the previous page).
  final pulumi.Input<String?>? createdBefore,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Maximum number of relays to return per page. Values above the maximum are
  /// clamped to it rather than rejected.
  final pulumi.Input<int?>? perPage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'asc': ?asc,
      'createdAfter': ?createdAfter,
      'createdBefore': ?createdBefore,
      'maxItems': ?maxItems,
      'perPage': ?perPage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      asc: pulumi.decodeOptionalInput(map['asc'], pulumi.decodeBool),
      createdAfter: pulumi.decodeOptionalInput(
        map['createdAfter'],
        pulumi.decodeString,
      ),
      createdBefore: pulumi.decodeOptionalInput(
        map['createdBefore'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      perPage: pulumi.decodeOptionalInput(map['perPage'], pulumi.decodeInt),
    );
  }
}
