// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_router_nat_log_config.dart';
import 'get_router_nat_nat64_subnetwork.dart';
import 'get_router_nat_rule.dart';
import 'get_router_nat_subnetwork.dart';

/// Result data returned by getRouterNat.
class const GetRouterNatResult({
  final String? autoNetworkTier,
  final String? deletionPolicy,
  final List<String>? drainNatIps,
  final bool? enableDynamicPortAllocation,
  final bool? enableEndpointIndependentMapping,
  final List<String>? endpointTypes,
  final int? icmpIdleTimeoutSec,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<String>? initialNatIps,
  final List<GetRouterNatLogConfig>? logConfigs,
  final int? maxPortsPerVm,
  final int? minPortsPerVm,
  final String? name,
  final List<GetRouterNatNat64Subnetwork>? nat64Subnetworks,
  final String? natIpAllocateOption,
  final List<String>? natIps,
  final String? project,
  final String? region,
  final String? router,
  final List<GetRouterNatRule>? rules,
  final String? sourceSubnetworkIpRangesToNat,
  final String? sourceSubnetworkIpRangesToNat64,
  final List<GetRouterNatSubnetwork>? subnetworks,
  final int? tcpEstablishedIdleTimeoutSec,
  final int? tcpTimeWaitTimeoutSec,
  final int? tcpTransitoryIdleTimeoutSec,
  final String? type,
  final int? udpIdleTimeoutSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoNetworkTier': ?autoNetworkTier,
      'deletionPolicy': ?deletionPolicy,
      'drainNatIps': ?drainNatIps,
      'enableDynamicPortAllocation': ?enableDynamicPortAllocation,
      'enableEndpointIndependentMapping': ?enableEndpointIndependentMapping,
      'endpointTypes': ?endpointTypes,
      'icmpIdleTimeoutSec': ?icmpIdleTimeoutSec,
      'id': ?id,
      'initialNatIps': ?initialNatIps,
      'logConfigs': ?switch (logConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRouterNatLogConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'maxPortsPerVm': ?maxPortsPerVm,
      'minPortsPerVm': ?minPortsPerVm,
      'name': ?name,
      'nat64Subnetworks': ?switch (nat64Subnetworks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRouterNatNat64Subnetwork,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'natIpAllocateOption': ?natIpAllocateOption,
      'natIps': ?natIps,
      'project': ?project,
      'region': ?region,
      'router': ?router,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRouterNatRule, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'sourceSubnetworkIpRangesToNat': ?sourceSubnetworkIpRangesToNat,
      'sourceSubnetworkIpRangesToNat64': ?sourceSubnetworkIpRangesToNat64,
      'subnetworks': ?switch (subnetworks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRouterNatSubnetwork, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tcpEstablishedIdleTimeoutSec': ?tcpEstablishedIdleTimeoutSec,
      'tcpTimeWaitTimeoutSec': ?tcpTimeWaitTimeoutSec,
      'tcpTransitoryIdleTimeoutSec': ?tcpTransitoryIdleTimeoutSec,
      'type': ?type,
      'udpIdleTimeoutSec': ?udpIdleTimeoutSec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoNetworkTier: pulumi.decodeOptional(
        map['autoNetworkTier'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      drainNatIps: pulumi.decodeOptional(
        map['drainNatIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableDynamicPortAllocation: pulumi.decodeOptional(
        map['enableDynamicPortAllocation'],
        pulumi.decodeBool,
      ),
      enableEndpointIndependentMapping: pulumi.decodeOptional(
        map['enableEndpointIndependentMapping'],
        pulumi.decodeBool,
      ),
      endpointTypes: pulumi.decodeOptional(
        map['endpointTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      icmpIdleTimeoutSec: pulumi.decodeOptional(
        map['icmpIdleTimeoutSec'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      initialNatIps: pulumi.decodeOptional(
        map['initialNatIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logConfigs: pulumi.decodeOptional(
        map['logConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetRouterNatLogConfig.fromMap),
      ),
      maxPortsPerVm: pulumi.decodeOptional(
        map['maxPortsPerVm'],
        pulumi.decodeInt,
      ),
      minPortsPerVm: pulumi.decodeOptional(
        map['minPortsPerVm'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nat64Subnetworks: pulumi.decodeOptional(
        map['nat64Subnetworks'],
        (value) =>
            pulumi.decodeObjectList(value, GetRouterNatNat64Subnetwork.fromMap),
      ),
      natIpAllocateOption: pulumi.decodeOptional(
        map['natIpAllocateOption'],
        pulumi.decodeString,
      ),
      natIps: pulumi.decodeOptional(
        map['natIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      router: pulumi.decodeOptional(map['router'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, GetRouterNatRule.fromMap),
      ),
      sourceSubnetworkIpRangesToNat: pulumi.decodeOptional(
        map['sourceSubnetworkIpRangesToNat'],
        pulumi.decodeString,
      ),
      sourceSubnetworkIpRangesToNat64: pulumi.decodeOptional(
        map['sourceSubnetworkIpRangesToNat64'],
        pulumi.decodeString,
      ),
      subnetworks: pulumi.decodeOptional(
        map['subnetworks'],
        (value) =>
            pulumi.decodeObjectList(value, GetRouterNatSubnetwork.fromMap),
      ),
      tcpEstablishedIdleTimeoutSec: pulumi.decodeOptional(
        map['tcpEstablishedIdleTimeoutSec'],
        pulumi.decodeInt,
      ),
      tcpTimeWaitTimeoutSec: pulumi.decodeOptional(
        map['tcpTimeWaitTimeoutSec'],
        pulumi.decodeInt,
      ),
      tcpTransitoryIdleTimeoutSec: pulumi.decodeOptional(
        map['tcpTransitoryIdleTimeoutSec'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      udpIdleTimeoutSec: pulumi.decodeOptional(
        map['udpIdleTimeoutSec'],
        pulumi.decodeInt,
      ),
    );
  }
}
