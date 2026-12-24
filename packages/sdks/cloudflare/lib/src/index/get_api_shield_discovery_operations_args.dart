// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_api_shield_discovery_operations_get_api_shield_discovery_operations_args_doc}
/// Arguments for getApiShieldDiscoveryOperations.
/// {@endtemplate}
/// {@macro pulumi_index_get_api_shield_discovery_operations_get_api_shield_discovery_operations_args_doc}
class const GetApiShieldDiscoveryOperationsArgs({
  final pulumi.Input<bool?>? diff,
  final pulumi.Input<String?>? direction,
  final pulumi.Input<String?>? endpoint,
  final pulumi.Input<List<String>?>? hosts,
  final pulumi.Input<int?>? maxItems,
  final pulumi.Input<List<String>?>? methods,
  final pulumi.Input<String?>? order,
  final pulumi.Input<String?>? origin,
  final pulumi.Input<String?>? state,
  final pulumi.Input<String?>? zoneId,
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
      'state': ?state,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diff: pulumi.decodeOptionalInput(map['diff'], pulumi.decodeBool),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      methods: pulumi.decodeOptionalInput(
        map['methods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      origin: pulumi.decodeOptionalInput(map['origin'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
