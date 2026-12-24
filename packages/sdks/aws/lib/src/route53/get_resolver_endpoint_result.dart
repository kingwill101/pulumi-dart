// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resolver_endpoint_filter.dart';

/// Result data returned by getResolverEndpoint.
class const GetResolverEndpointResult({
  /// Computed ARN of the Route53 Resolver Endpoint.
  final String? arn,

  /// Direction of the queries to or from the Resolver Endpoint .
  final String? direction,
  final List<GetResolverEndpointFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of IPaddresses that have been associated with the Resolver Endpoint.
  final List<String>? ipAddresses,
  final String? name,

  /// The protocols used by the Resolver endpoint.
  final List<String>? protocols,
  final String? region,
  final String? resolverEndpointId,

  /// The Resolver endpoint IP address type.
  final String? resolverEndpointType,

  /// Boolean indicating whether RNI enhanced metrics are enabled for the Resolver endpoint.
  final bool? rniEnhancedMetricsEnabled,

  /// Current status of the Resolver Endpoint.
  final String? status,

  /// Boolean indicating whether target name server metrics are enabled for the outbound Resolver endpoints.
  final bool? targetNameServerMetricsEnabled,

  /// ID of the Host VPC that the Resolver Endpoint resides in.
  final String? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'direction': ?direction,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResolverEndpointFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'ipAddresses': ?ipAddresses,
      'name': ?name,
      'protocols': ?protocols,
      'region': ?region,
      'resolverEndpointId': ?resolverEndpointId,
      'resolverEndpointType': ?resolverEndpointType,
      'rniEnhancedMetricsEnabled': ?rniEnhancedMetricsEnabled,
      'status': ?status,
      'targetNameServerMetricsEnabled': ?targetNameServerMetricsEnabled,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetResolverEndpointFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddresses: pulumi.decodeOptional(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      protocols: pulumi.decodeOptional(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resolverEndpointId: pulumi.decodeOptional(
        map['resolverEndpointId'],
        pulumi.decodeString,
      ),
      resolverEndpointType: pulumi.decodeOptional(
        map['resolverEndpointType'],
        pulumi.decodeString,
      ),
      rniEnhancedMetricsEnabled: pulumi.decodeOptional(
        map['rniEnhancedMetricsEnabled'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      targetNameServerMetricsEnabled: pulumi.decodeOptional(
        map['targetNameServerMetricsEnabled'],
        pulumi.decodeBool,
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
    );
  }
}
