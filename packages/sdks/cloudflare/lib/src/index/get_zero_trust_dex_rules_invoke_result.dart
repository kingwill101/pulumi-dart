// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dex_rules_result.dart';

/// Result data returned by getZeroTrustDexRules.
class const GetZeroTrustDexRulesInvokeResult({
  /// Unique identifier linked to an account.
  final String? accountId,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Filter results by rule name.
  final String? name,

  /// The items returned by the data source
  final List<GetZeroTrustDexRulesResult>? results,

  /// Which property to sort results by.
  /// Available values: "name", "created*at", "updated*at".
  final String? sortBy,

  /// Sort direction for sortBy property.
  /// Available values: "ASC", "DESC".
  final String? sortOrder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'name': ?name,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDexRulesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sortBy': ?sortBy,
      'sortOrder': ?sortOrder,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetZeroTrustDexRulesResult.fromMap),
      ),
      sortBy: pulumi.decodeOptional(map['sortBy'], pulumi.decodeString),
      sortOrder: pulumi.decodeOptional(map['sortOrder'], pulumi.decodeString),
    );
  }
}
