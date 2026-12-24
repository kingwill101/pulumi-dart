// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secrets_store_secrets_result.dart';

/// Result data returned by getSecretsStoreSecrets.
class const GetSecretsStoreSecretsInvokeResult({
  final String? accountId,

  /// Direction to sort objects.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Order secrets by values in the given field.
  /// Available values: "name", "comment", "created", "modified", "status".
  final String? order,

  /// The items returned by the data source
  final List<GetSecretsStoreSecretsResult>? results,

  /// Only secrets with the given scopes will be returned.
  final List<String>? scopes,

  /// Search secrets using a filter string, filtering across name and comment.
  final String? search,
  final String? storeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'maxItems': ?maxItems,
      'order': ?order,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSecretsStoreSecretsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'scopes': ?scopes,
      'search': ?search,
      'storeId': ?storeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecretsStoreSecretsResult.fromMap,
        ),
      ),
      scopes: pulumi.decodeOptional(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      search: pulumi.decodeOptional(map['search'], pulumi.decodeString),
      storeId: pulumi.decodeOptional(map['storeId'], pulumi.decodeString),
    );
  }
}
