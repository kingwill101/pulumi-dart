// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_gateway_proxy_endpoint_filter.dart';

/// Result data returned by getZeroTrustGatewayProxyEndpoint.
class const GetZeroTrustGatewayProxyEndpointResult({
  final String? accountId,
  final String? createdAt,
  final GetZeroTrustGatewayProxyEndpointFilter? filter,
  final String? id,
  final List<String>? ips,
  final String? kind,
  final String? name,
  final String? proxyEndpointId,
  final String? subdomain,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'ips': ?ips,
      'kind': ?kind,
      'name': ?name,
      'proxyEndpointId': ?proxyEndpointId,
      'subdomain': ?subdomain,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustGatewayProxyEndpointFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ips: pulumi.decodeOptional(
        map['ips'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      proxyEndpointId: pulumi.decodeOptional(
        map['proxyEndpointId'],
        pulumi.decodeString,
      ),
      subdomain: pulumi.decodeOptional(map['subdomain'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
