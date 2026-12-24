// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_accounts_result.dart';

/// Result data returned by getAccounts.
class const GetAccountsInvokeResult({
  /// Direction to order results.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Name of the account.
  final String? name,

  /// The items returned by the data source
  final List<GetAccountsResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': ?direction,
      'maxItems': ?maxItems,
      'name': ?name,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAccountsResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(value, GetAccountsResult.fromMap),
      ),
    );
  }
}
