// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMoqRelayFilter({
  /// Sort order by `created`. When true, results are returned oldest-first
  /// (ascending); otherwise newest-first (descending, the default).
  required final pulumi.Input<bool> asc,

  /// Cursor for pagination. Returns relays created strictly after this
  /// RFC 3339 timestamp (typically the `created` value of the last item
  /// on the current page, to fetch the next page).
  final pulumi.Input<String?>? createdAfter,

  /// Cursor for pagination. Returns relays created strictly before this
  /// RFC 3339 timestamp (typically the `created` value of the first item
  /// on the current page, to fetch the previous page).
  final pulumi.Input<String?>? createdBefore,

  /// Maximum number of relays to return per page. Values above the maximum are
  /// clamped to it rather than rejected.
  required final pulumi.Input<int> perPage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asc': asc,
      'createdAfter': ?createdAfter,
      'createdBefore': ?createdBefore,
      'perPage': perPage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asc: pulumi.decodeInput(map['asc'], pulumi.decodeBool),
      createdAfter: pulumi.decodeOptionalInput(
        map['createdAfter'],
        pulumi.decodeString,
      ),
      createdBefore: pulumi.decodeOptionalInput(
        map['createdBefore'],
        pulumi.decodeString,
      ),
      perPage: pulumi.decodeInput(map['perPage'], pulumi.decodeInt),
    );
  }
}
