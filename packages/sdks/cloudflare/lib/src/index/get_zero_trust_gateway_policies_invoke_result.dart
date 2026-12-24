// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_gateway_policies_result.dart';

/// Result data returned by getZeroTrustGatewayPolicies.
class const GetZeroTrustGatewayPoliciesInvokeResult({
  /// Specify the Cloudflare account identifier.
  final String? accountId,

  /// Sort direction. When `orderBy` is omitted, this controls the direction
  /// of the existing precedence ordering. Shared rules remain first in either
  /// direction. Accepted values are `asc` and `desc`.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Filter the returned rules by one or more `field:value` pairs. Repeat the
  /// parameter to combine filters with logical AND.
  final List<String>? filters,
  final int? maxItems,
  final String? orderBy,
  final List<GetZeroTrustGatewayPoliciesResult>? results,
  final String? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'filters': ?filters,
      'maxItems': ?maxItems,
      'orderBy': ?orderBy,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustGatewayPoliciesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      orderBy: pulumi.decodeOptional(map['orderBy'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustGatewayPoliciesResult.fromMap,
        ),
      ),
      search: pulumi.decodeOptional(map['search'], pulumi.decodeString),
    );
  }
}
