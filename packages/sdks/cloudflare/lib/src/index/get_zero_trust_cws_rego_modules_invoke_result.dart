// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_rego_modules_result.dart';

/// Result data returned by getZeroTrustCwsRegoModules.
class const GetZeroTrustCwsRegoModulesInvokeResult({
  /// Cloudflare account ID (32-character hexadecimal string)
  final String? accountId,

  /// Sort direction (default: asc)
  /// Available values: "asc", "desc".
  final String? direction,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Filter by Rego module name (case-insensitive substring match)
  final String? name,

  /// Field to order results by (default: created*at)
  /// Available values: "name", "created*at", "updatedAt".
  final String? order,

  /// Filter by package path (case-sensitive literal substring match)
  final String? packagePath,

  /// The items returned by the data source
  final List<GetZeroTrustCwsRegoModulesResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'maxItems': ?maxItems,
      'name': ?name,
      'order': ?order,
      'packagePath': ?packagePath,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustCwsRegoModulesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      packagePath: pulumi.decodeOptional(
        map['packagePath'],
        pulumi.decodeString,
      ),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustCwsRegoModulesResult.fromMap,
        ),
      ),
    );
  }
}
