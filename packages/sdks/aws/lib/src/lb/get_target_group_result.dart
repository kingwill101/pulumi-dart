// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_target_group_health_check.dart';
import 'get_target_group_stickiness.dart';

/// Result data returned by getTargetGroup.
class const GetTargetGroupResult({
  final String? arn,
  final String? arnSuffix,
  final bool? connectionTermination,
  final String? deregistrationDelay,
  final GetTargetGroupHealthCheck? healthCheck,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? lambdaMultiValueHeadersEnabled,
  final List<String>? loadBalancerArns,
  final String? loadBalancingAlgorithmType,
  final String? loadBalancingAnomalyMitigation,
  final String? loadBalancingCrossZoneEnabled,
  final String? name,
  final int? port,
  final String? preserveClientIp,
  final String? protocol,
  final String? protocolVersion,
  final bool? proxyProtocolV2,
  final String? region,
  final int? slowStart,
  final GetTargetGroupStickiness? stickiness,
  final Map<String, String>? tags,
  final int? targetControlPort,
  final String? targetType,
  final String? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'arnSuffix': ?arnSuffix,
      'connectionTermination': ?connectionTermination,
      'deregistrationDelay': ?deregistrationDelay,
      'healthCheck': ?healthCheck?.toMap(),
      'id': ?id,
      'lambdaMultiValueHeadersEnabled': ?lambdaMultiValueHeadersEnabled,
      'loadBalancerArns': ?loadBalancerArns,
      'loadBalancingAlgorithmType': ?loadBalancingAlgorithmType,
      'loadBalancingAnomalyMitigation': ?loadBalancingAnomalyMitigation,
      'loadBalancingCrossZoneEnabled': ?loadBalancingCrossZoneEnabled,
      'name': ?name,
      'port': ?port,
      'preserveClientIp': ?preserveClientIp,
      'protocol': ?protocol,
      'protocolVersion': ?protocolVersion,
      'proxyProtocolV2': ?proxyProtocolV2,
      'region': ?region,
      'slowStart': ?slowStart,
      'stickiness': ?stickiness?.toMap(),
      'tags': ?tags,
      'targetControlPort': ?targetControlPort,
      'targetType': ?targetType,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      arnSuffix: pulumi.decodeOptional(map['arnSuffix'], pulumi.decodeString),
      connectionTermination: pulumi.decodeOptional(
        map['connectionTermination'],
        pulumi.decodeBool,
      ),
      deregistrationDelay: pulumi.decodeOptional(
        map['deregistrationDelay'],
        pulumi.decodeString,
      ),
      healthCheck: pulumi.decodeNullableObject(
        map['healthCheck'],
        GetTargetGroupHealthCheck.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lambdaMultiValueHeadersEnabled: pulumi.decodeOptional(
        map['lambdaMultiValueHeadersEnabled'],
        pulumi.decodeBool,
      ),
      loadBalancerArns: pulumi.decodeOptional(
        map['loadBalancerArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loadBalancingAlgorithmType: pulumi.decodeOptional(
        map['loadBalancingAlgorithmType'],
        pulumi.decodeString,
      ),
      loadBalancingAnomalyMitigation: pulumi.decodeOptional(
        map['loadBalancingAnomalyMitigation'],
        pulumi.decodeString,
      ),
      loadBalancingCrossZoneEnabled: pulumi.decodeOptional(
        map['loadBalancingCrossZoneEnabled'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      preserveClientIp: pulumi.decodeOptional(
        map['preserveClientIp'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      protocolVersion: pulumi.decodeOptional(
        map['protocolVersion'],
        pulumi.decodeString,
      ),
      proxyProtocolV2: pulumi.decodeOptional(
        map['proxyProtocolV2'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      slowStart: pulumi.decodeOptional(map['slowStart'], pulumi.decodeInt),
      stickiness: pulumi.decodeNullableObject(
        map['stickiness'],
        GetTargetGroupStickiness.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetControlPort: pulumi.decodeOptional(
        map['targetControlPort'],
        pulumi.decodeInt,
      ),
      targetType: pulumi.decodeOptional(map['targetType'], pulumi.decodeString),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
    );
  }
}
