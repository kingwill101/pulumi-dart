// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancer_access_logs.dart';
import 'get_load_balancer_connection_log.dart';
import 'get_load_balancer_health_check_log.dart';
import 'get_load_balancer_ipam_pool.dart';
import 'get_load_balancer_subnet_mapping.dart';

/// Result data returned by getLoadBalancer.
class const GetLoadBalancerResult({
  final GetLoadBalancerAccessLogs? accessLogs,
  final String? arn,
  final String? arnSuffix,
  final int? clientKeepAlive,
  final List<GetLoadBalancerConnectionLog>? connectionLogs,
  final String? customerOwnedIpv4Pool,
  final String? desyncMitigationMode,
  final String? dnsName,
  final String? dnsRecordClientRoutingPolicy,
  final bool? dropInvalidHeaderFields,
  final bool? enableCrossZoneLoadBalancing,
  final bool? enableDeletionProtection,
  final bool? enableHttp2,
  final String? enablePrefixForIpv6SourceNat,
  final bool? enableTlsVersionAndCipherSuiteHeaders,
  final bool? enableWafFailOpen,
  final bool? enableXffClientPort,
  final bool? enableZonalShift,
  final String? enforceSecurityGroupInboundRulesOnPrivateLinkTraffic,
  final List<GetLoadBalancerHealthCheckLog>? healthCheckLogs,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final int? idleTimeout,
  final bool? internal,
  final String? ipAddressType,
  final List<GetLoadBalancerIpamPool>? ipamPools,
  final String? loadBalancerType,
  final String? name,
  final bool? preserveHostHeader,
  final String? region,
  final int? secondaryIpsAutoAssignedPerSubnet,
  final List<String>? securityGroups,
  final List<GetLoadBalancerSubnetMapping>? subnetMappings,
  final List<String>? subnets,
  final Map<String, String>? tags,
  final String? vpcId,
  final String? xffHeaderProcessingMode,
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLogs': ?accessLogs?.toMap(),
      'arn': ?arn,
      'arnSuffix': ?arnSuffix,
      'clientKeepAlive': ?clientKeepAlive,
      'connectionLogs': ?switch (connectionLogs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLoadBalancerConnectionLog,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'customerOwnedIpv4Pool': ?customerOwnedIpv4Pool,
      'desyncMitigationMode': ?desyncMitigationMode,
      'dnsName': ?dnsName,
      'dnsRecordClientRoutingPolicy': ?dnsRecordClientRoutingPolicy,
      'dropInvalidHeaderFields': ?dropInvalidHeaderFields,
      'enableCrossZoneLoadBalancing': ?enableCrossZoneLoadBalancing,
      'enableDeletionProtection': ?enableDeletionProtection,
      'enableHttp2': ?enableHttp2,
      'enablePrefixForIpv6SourceNat': ?enablePrefixForIpv6SourceNat,
      'enableTlsVersionAndCipherSuiteHeaders':
          ?enableTlsVersionAndCipherSuiteHeaders,
      'enableWafFailOpen': ?enableWafFailOpen,
      'enableXffClientPort': ?enableXffClientPort,
      'enableZonalShift': ?enableZonalShift,
      'enforceSecurityGroupInboundRulesOnPrivateLinkTraffic':
          ?enforceSecurityGroupInboundRulesOnPrivateLinkTraffic,
      'healthCheckLogs': ?switch (healthCheckLogs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLoadBalancerHealthCheckLog,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'idleTimeout': ?idleTimeout,
      'internal': ?internal,
      'ipAddressType': ?ipAddressType,
      'ipamPools': ?switch (ipamPools) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLoadBalancerIpamPool,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'loadBalancerType': ?loadBalancerType,
      'name': ?name,
      'preserveHostHeader': ?preserveHostHeader,
      'region': ?region,
      'secondaryIpsAutoAssignedPerSubnet': ?secondaryIpsAutoAssignedPerSubnet,
      'securityGroups': ?securityGroups,
      'subnetMappings': ?switch (subnetMappings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLoadBalancerSubnetMapping,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'subnets': ?subnets,
      'tags': ?tags,
      'vpcId': ?vpcId,
      'xffHeaderProcessingMode': ?xffHeaderProcessingMode,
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
      arnSuffix: pulumi.decodeOptional(map['arnSuffix'], pulumi.decodeString),
      clientKeepAlive: pulumi.decodeOptional(
        map['clientKeepAlive'],
        pulumi.decodeInt,
      ),
      connectionLogs: pulumi.decodeOptional(
        map['connectionLogs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLoadBalancerConnectionLog.fromMap,
        ),
      ),
      customerOwnedIpv4Pool: pulumi.decodeOptional(
        map['customerOwnedIpv4Pool'],
        pulumi.decodeString,
      ),
      desyncMitigationMode: pulumi.decodeOptional(
        map['desyncMitigationMode'],
        pulumi.decodeString,
      ),
      dnsName: pulumi.decodeOptional(map['dnsName'], pulumi.decodeString),
      dnsRecordClientRoutingPolicy: pulumi.decodeOptional(
        map['dnsRecordClientRoutingPolicy'],
        pulumi.decodeString,
      ),
      dropInvalidHeaderFields: pulumi.decodeOptional(
        map['dropInvalidHeaderFields'],
        pulumi.decodeBool,
      ),
      enableCrossZoneLoadBalancing: pulumi.decodeOptional(
        map['enableCrossZoneLoadBalancing'],
        pulumi.decodeBool,
      ),
      enableDeletionProtection: pulumi.decodeOptional(
        map['enableDeletionProtection'],
        pulumi.decodeBool,
      ),
      enableHttp2: pulumi.decodeOptional(map['enableHttp2'], pulumi.decodeBool),
      enablePrefixForIpv6SourceNat: pulumi.decodeOptional(
        map['enablePrefixForIpv6SourceNat'],
        pulumi.decodeString,
      ),
      enableTlsVersionAndCipherSuiteHeaders: pulumi.decodeOptional(
        map['enableTlsVersionAndCipherSuiteHeaders'],
        pulumi.decodeBool,
      ),
      enableWafFailOpen: pulumi.decodeOptional(
        map['enableWafFailOpen'],
        pulumi.decodeBool,
      ),
      enableXffClientPort: pulumi.decodeOptional(
        map['enableXffClientPort'],
        pulumi.decodeBool,
      ),
      enableZonalShift: pulumi.decodeOptional(
        map['enableZonalShift'],
        pulumi.decodeBool,
      ),
      enforceSecurityGroupInboundRulesOnPrivateLinkTraffic: pulumi
          .decodeOptional(
            map['enforceSecurityGroupInboundRulesOnPrivateLinkTraffic'],
            pulumi.decodeString,
          ),
      healthCheckLogs: pulumi.decodeOptional(
        map['healthCheckLogs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLoadBalancerHealthCheckLog.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      idleTimeout: pulumi.decodeOptional(map['idleTimeout'], pulumi.decodeInt),
      internal: pulumi.decodeOptional(map['internal'], pulumi.decodeBool),
      ipAddressType: pulumi.decodeOptional(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      ipamPools: pulumi.decodeOptional(
        map['ipamPools'],
        (value) =>
            pulumi.decodeObjectList(value, GetLoadBalancerIpamPool.fromMap),
      ),
      loadBalancerType: pulumi.decodeOptional(
        map['loadBalancerType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      preserveHostHeader: pulumi.decodeOptional(
        map['preserveHostHeader'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      secondaryIpsAutoAssignedPerSubnet: pulumi.decodeOptional(
        map['secondaryIpsAutoAssignedPerSubnet'],
        pulumi.decodeInt,
      ),
      securityGroups: pulumi.decodeOptional(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetMappings: pulumi.decodeOptional(
        map['subnetMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLoadBalancerSubnetMapping.fromMap,
        ),
      ),
      subnets: pulumi.decodeOptional(
        map['subnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
      xffHeaderProcessingMode: pulumi.decodeOptional(
        map['xffHeaderProcessingMode'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
