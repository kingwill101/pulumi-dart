// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancer_domain.dart';
import 'get_load_balancer_firewall.dart';
import 'get_load_balancer_forwarding_rule.dart';
import 'get_load_balancer_glb_setting.dart';
import 'get_load_balancer_healthcheck.dart';
import 'get_load_balancer_sticky_session.dart';

/// Result data returned by getLoadBalancer.
class const GetLoadBalancerResult({
  final String? algorithm,
  final bool? disableLetsEncryptDnsRecords,
  final List<GetLoadBalancerDomain>? domains,
  final List<int>? dropletIds,
  final String? dropletTag,
  final bool? enableBackendKeepalive,
  final bool? enableProxyProtocol,
  final List<GetLoadBalancerFirewall>? firewalls,
  final List<GetLoadBalancerForwardingRule>? forwardingRules,
  final List<GetLoadBalancerGlbSetting>? glbSettings,
  final List<GetLoadBalancerHealthcheck>? healthchecks,
  final int? httpIdleTimeoutSeconds,
  final String? id,
  final String? ip,
  final String? ipv6,
  final String? loadBalancerUrn,
  final String? name,
  final String? network,
  final String? projectId,
  final bool? redirectHttpToHttps,
  final String? region,
  final String? size,
  final int? sizeUnit,
  final String? status,
  final List<GetLoadBalancerStickySession>? stickySessions,
  final String? subnetUuid,
  final List<String>? targetLoadBalancerIds,
  final String? type,
  final String? vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': ?algorithm,
      'disableLetsEncryptDnsRecords': ?disableLetsEncryptDnsRecords,
      'domains': ?switch (domains) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetLoadBalancerDomain, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'dropletIds': ?dropletIds,
      'dropletTag': ?dropletTag,
      'enableBackendKeepalive': ?enableBackendKeepalive,
      'enableProxyProtocol': ?enableProxyProtocol,
      'firewalls': ?switch (firewalls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLoadBalancerFirewall,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'forwardingRules': ?switch (forwardingRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLoadBalancerForwardingRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'glbSettings': ?switch (glbSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLoadBalancerGlbSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'healthchecks': ?switch (healthchecks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLoadBalancerHealthcheck,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'httpIdleTimeoutSeconds': ?httpIdleTimeoutSeconds,
      'id': ?id,
      'ip': ?ip,
      'ipv6': ?ipv6,
      'loadBalancerUrn': ?loadBalancerUrn,
      'name': ?name,
      'network': ?network,
      'projectId': ?projectId,
      'redirectHttpToHttps': ?redirectHttpToHttps,
      'region': ?region,
      'size': ?size,
      'sizeUnit': ?sizeUnit,
      'status': ?status,
      'stickySessions': ?switch (stickySessions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLoadBalancerStickySession,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'subnetUuid': ?subnetUuid,
      'targetLoadBalancerIds': ?targetLoadBalancerIds,
      'type': ?type,
      'vpcUuid': ?vpcUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeOptional(map['algorithm'], pulumi.decodeString),
      disableLetsEncryptDnsRecords: pulumi.decodeOptional(
        map['disableLetsEncryptDnsRecords'],
        pulumi.decodeBool,
      ),
      domains: pulumi.decodeOptional(
        map['domains'],
        (value) =>
            pulumi.decodeObjectList(value, GetLoadBalancerDomain.fromMap),
      ),
      dropletIds: pulumi.decodeOptional(
        map['dropletIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      dropletTag: pulumi.decodeOptional(map['dropletTag'], pulumi.decodeString),
      enableBackendKeepalive: pulumi.decodeOptional(
        map['enableBackendKeepalive'],
        pulumi.decodeBool,
      ),
      enableProxyProtocol: pulumi.decodeOptional(
        map['enableProxyProtocol'],
        pulumi.decodeBool,
      ),
      firewalls: pulumi.decodeOptional(
        map['firewalls'],
        (value) =>
            pulumi.decodeObjectList(value, GetLoadBalancerFirewall.fromMap),
      ),
      forwardingRules: pulumi.decodeOptional(
        map['forwardingRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLoadBalancerForwardingRule.fromMap,
        ),
      ),
      glbSettings: pulumi.decodeOptional(
        map['glbSettings'],
        (value) =>
            pulumi.decodeObjectList(value, GetLoadBalancerGlbSetting.fromMap),
      ),
      healthchecks: pulumi.decodeOptional(
        map['healthchecks'],
        (value) =>
            pulumi.decodeObjectList(value, GetLoadBalancerHealthcheck.fromMap),
      ),
      httpIdleTimeoutSeconds: pulumi.decodeOptional(
        map['httpIdleTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ip: pulumi.decodeOptional(map['ip'], pulumi.decodeString),
      ipv6: pulumi.decodeOptional(map['ipv6'], pulumi.decodeString),
      loadBalancerUrn: pulumi.decodeOptional(
        map['loadBalancerUrn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      redirectHttpToHttps: pulumi.decodeOptional(
        map['redirectHttpToHttps'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeString),
      sizeUnit: pulumi.decodeOptional(map['sizeUnit'], pulumi.decodeInt),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      stickySessions: pulumi.decodeOptional(
        map['stickySessions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLoadBalancerStickySession.fromMap,
        ),
      ),
      subnetUuid: pulumi.decodeOptional(map['subnetUuid'], pulumi.decodeString),
      targetLoadBalancerIds: pulumi.decodeOptional(
        map['targetLoadBalancerIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vpcUuid: pulumi.decodeOptional(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
