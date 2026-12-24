// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_shield_discovery_operations_result.dart';

/// Result data returned by getApiShieldDiscoveryOperations.
class const GetApiShieldDiscoveryOperationsInvokeResult({
  final bool? diff,
  final String? direction,
  final String? endpoint,
  final List<String>? hosts,
  final int? maxItems,
  final List<String>? methods,
  final String? order,
  final String? origin,
  final List<GetApiShieldDiscoveryOperationsResult>? results,
  final String? state,
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diff': ?diff,
      'direction': ?direction,
      'endpoint': ?endpoint,
      'hosts': ?hosts,
      'maxItems': ?maxItems,
      'methods': ?methods,
      'order': ?order,
      'origin': ?origin,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApiShieldDiscoveryOperationsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'state': ?state,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diff: pulumi.decodeOptional(map['diff'], pulumi.decodeBool),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      hosts: pulumi.decodeOptional(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      methods: pulumi.decodeOptional(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      origin: pulumi.decodeOptional(map['origin'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApiShieldDiscoveryOperationsResult.fromMap,
        ),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
