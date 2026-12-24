// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancer_access_logs.dart';
import 'get_load_balancer_health_check.dart';
import 'get_load_balancer_listener.dart';

/// Result data returned by getLoadBalancer.
class const GetLoadBalancerResult({
  final GetLoadBalancerAccessLogs? accessLogs,
  final String? arn,
  final List<String>? availabilityZones,
  final bool? connectionDraining,
  final int? connectionDrainingTimeout,
  final bool? crossZoneLoadBalancing,
  final String? desyncMitigationMode,
  final String? dnsName,
  final GetLoadBalancerHealthCheck? healthCheck,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final int? idleTimeout,
  final List<String>? instances,
  final bool? internal,
  final List<GetLoadBalancerListener>? listeners,
  final String? name,
  final String? region,
  final List<String>? securityGroups,
  final String? sourceSecurityGroup,
  final String? sourceSecurityGroupId,
  final List<String>? subnets,
  final Map<String, String>? tags,
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLogs': ?accessLogs?.toMap(),
      'arn': ?arn,
      'availabilityZones': ?availabilityZones,
      'connectionDraining': ?connectionDraining,
      'connectionDrainingTimeout': ?connectionDrainingTimeout,
      'crossZoneLoadBalancing': ?crossZoneLoadBalancing,
      'desyncMitigationMode': ?desyncMitigationMode,
      'dnsName': ?dnsName,
      'healthCheck': ?healthCheck?.toMap(),
      'id': ?id,
      'idleTimeout': ?idleTimeout,
      'instances': ?instances,
      'internal': ?internal,
      'listeners': ?switch (listeners) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLoadBalancerListener,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'region': ?region,
      'securityGroups': ?securityGroups,
      'sourceSecurityGroup': ?sourceSecurityGroup,
      'sourceSecurityGroupId': ?sourceSecurityGroupId,
      'subnets': ?subnets,
      'tags': ?tags,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLogs: pulumi.decodeNullableObject(
        map['accessLogs'],
        GetLoadBalancerAccessLogs.fromMap,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      availabilityZones: pulumi.decodeOptional(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectionDraining: pulumi.decodeOptional(
        map['connectionDraining'],
        pulumi.decodeBool,
      ),
      connectionDrainingTimeout: pulumi.decodeOptional(
        map['connectionDrainingTimeout'],
        pulumi.decodeInt,
      ),
      crossZoneLoadBalancing: pulumi.decodeOptional(
        map['crossZoneLoadBalancing'],
        pulumi.decodeBool,
      ),
      desyncMitigationMode: pulumi.decodeOptional(
        map['desyncMitigationMode'],
        pulumi.decodeString,
      ),
      dnsName: pulumi.decodeOptional(map['dnsName'], pulumi.decodeString),
      healthCheck: pulumi.decodeNullableObject(
        map['healthCheck'],
        GetLoadBalancerHealthCheck.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      idleTimeout: pulumi.decodeOptional(map['idleTimeout'], pulumi.decodeInt),
      instances: pulumi.decodeOptional(
        map['instances'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      internal: pulumi.decodeOptional(map['internal'], pulumi.decodeBool),
      listeners: pulumi.decodeOptional(
        map['listeners'],
        (value) =>
            pulumi.decodeObjectList(value, GetLoadBalancerListener.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityGroups: pulumi.decodeOptional(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceSecurityGroup: pulumi.decodeOptional(
        map['sourceSecurityGroup'],
        pulumi.decodeString,
      ),
      sourceSecurityGroupId: pulumi.decodeOptional(
        map['sourceSecurityGroupId'],
        pulumi.decodeString,
      ),
      subnets: pulumi.decodeOptional(
        map['subnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
