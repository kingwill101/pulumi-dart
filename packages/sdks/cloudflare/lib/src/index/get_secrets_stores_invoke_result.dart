// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secrets_stores_result.dart';

/// Result data returned by getSecretsStores.
class const GetSecretsStoresInvokeResult({
  /// Account Identifier.
  final String? accountId,

  /// Direction to sort objects.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Order stores by values in the given field.
  /// Available values: "name", "created", "modified".
  final String? order,

  /// The items returned by the data source
  final List<GetSecretsStoresResult>? results,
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
          pulumi.Input.encodeList<GetSecretsStoresResult, Map<String, dynamic>>(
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
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetSecretsStoresResult.fromMap),
      ),
    );
  }
}
