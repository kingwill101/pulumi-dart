// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_gateway_proxy_endpoints_result.dart';

/// Result data returned by getZeroTrustGatewayProxyEndpoints.
class const GetZeroTrustGatewayProxyEndpointsInvokeResult({
  final String? accountId,
  final String? direction,
  final List<String>? filters,
  final int? maxItems,
  final String? orderBy,
  final List<GetZeroTrustGatewayProxyEndpointsResult>? results,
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
            GetZeroTrustGatewayProxyEndpointsResult,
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
          GetZeroTrustGatewayProxyEndpointsResult.fromMap,
        ),
      ),
      search: pulumi.decodeOptional(map['search'], pulumi.decodeString),
    );
  }
}
