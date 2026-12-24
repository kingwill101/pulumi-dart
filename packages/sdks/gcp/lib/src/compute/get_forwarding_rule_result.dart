// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_forwarding_rule_service_directory_registration.dart';

/// Result data returned by getForwardingRule.
class const GetForwardingRuleResult({
  final bool? allPorts,
  final bool? allowGlobalAccess,
  final bool? allowPscGlobalAccess,
  final String? backendService,
  final String? baseForwardingRule,
  final String? creationTimestamp,
  final String? deletionPolicy,
  final String? description,
  final Map<String, String>? effectiveLabels,
  final int? forwardingRuleId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? ipAddress,
  final String? ipCollection,
  final String? ipProtocol,
  final String? ipVersion,
  final bool? isMirroringCollector,
  final String? labelFingerprint,
  final Map<String, String>? labels,
  final String? loadBalancingScheme,
  final String? name,
  final String? network,
  final String? networkTier,
  final bool? noAutomateDnsZone,
  final String? portRange,
  final List<String>? ports,
  final String? project,
  final String? pscConnectionId,
  final String? pscConnectionStatus,
  final Map<String, String>? pulumiLabels,
  final bool? recreateClosedPsc,
  final String? region,
  final String? selfLink,
  final List<GetForwardingRuleServiceDirectoryRegistration>?
  serviceDirectoryRegistrations,
  final String? serviceLabel,
  final String? serviceName,
  final List<String>? sourceIpRanges,
  final String? subnetwork,
  final String? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allPorts': ?allPorts,
      'allowGlobalAccess': ?allowGlobalAccess,
      'allowPscGlobalAccess': ?allowPscGlobalAccess,
      'backendService': ?backendService,
      'baseForwardingRule': ?baseForwardingRule,
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'forwardingRuleId': ?forwardingRuleId,
      'id': ?id,
      'ipAddress': ?ipAddress,
      'ipCollection': ?ipCollection,
      'ipProtocol': ?ipProtocol,
      'ipVersion': ?ipVersion,
      'isMirroringCollector': ?isMirroringCollector,
      'labelFingerprint': ?labelFingerprint,
      'labels': ?labels,
      'loadBalancingScheme': ?loadBalancingScheme,
      'name': ?name,
      'network': ?network,
      'networkTier': ?networkTier,
      'noAutomateDnsZone': ?noAutomateDnsZone,
      'portRange': ?portRange,
      'ports': ?ports,
      'project': ?project,
      'pscConnectionId': ?pscConnectionId,
      'pscConnectionStatus': ?pscConnectionStatus,
      'pulumiLabels': ?pulumiLabels,
      'recreateClosedPsc': ?recreateClosedPsc,
      'region': ?region,
      'selfLink': ?selfLink,
      'serviceDirectoryRegistrations': ?switch (serviceDirectoryRegistrations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetForwardingRuleServiceDirectoryRegistration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serviceLabel': ?serviceLabel,
      'serviceName': ?serviceName,
      'sourceIpRanges': ?sourceIpRanges,
      'subnetwork': ?subnetwork,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allPorts: pulumi.decodeOptional(map['allPorts'], pulumi.decodeBool),
      allowGlobalAccess: pulumi.decodeOptional(
        map['allowGlobalAccess'],
        pulumi.decodeBool,
      ),
      allowPscGlobalAccess: pulumi.decodeOptional(
        map['allowPscGlobalAccess'],
        pulumi.decodeBool,
      ),
      backendService: pulumi.decodeOptional(
        map['backendService'],
        pulumi.decodeString,
      ),
      baseForwardingRule: pulumi.decodeOptional(
        map['baseForwardingRule'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      forwardingRuleId: pulumi.decodeOptional(
        map['forwardingRuleId'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      ipCollection: pulumi.decodeOptional(
        map['ipCollection'],
        pulumi.decodeString,
      ),
      ipProtocol: pulumi.decodeOptional(map['ipProtocol'], pulumi.decodeString),
      ipVersion: pulumi.decodeOptional(map['ipVersion'], pulumi.decodeString),
      isMirroringCollector: pulumi.decodeOptional(
        map['isMirroringCollector'],
        pulumi.decodeBool,
      ),
      labelFingerprint: pulumi.decodeOptional(
        map['labelFingerprint'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      loadBalancingScheme: pulumi.decodeOptional(
        map['loadBalancingScheme'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      networkTier: pulumi.decodeOptional(
        map['networkTier'],
        pulumi.decodeString,
      ),
      noAutomateDnsZone: pulumi.decodeOptional(
        map['noAutomateDnsZone'],
        pulumi.decodeBool,
      ),
      portRange: pulumi.decodeOptional(map['portRange'], pulumi.decodeString),
      ports: pulumi.decodeOptional(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pscConnectionId: pulumi.decodeOptional(
        map['pscConnectionId'],
        pulumi.decodeString,
      ),
      pscConnectionStatus: pulumi.decodeOptional(
        map['pscConnectionStatus'],
        pulumi.decodeString,
      ),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      recreateClosedPsc: pulumi.decodeOptional(
        map['recreateClosedPsc'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      serviceDirectoryRegistrations: pulumi.decodeOptional(
        map['serviceDirectoryRegistrations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetForwardingRuleServiceDirectoryRegistration.fromMap,
        ),
      ),
      serviceLabel: pulumi.decodeOptional(
        map['serviceLabel'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeOptional(
        map['serviceName'],
        pulumi.decodeString,
      ),
      sourceIpRanges: pulumi.decodeOptional(
        map['sourceIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetwork: pulumi.decodeOptional(map['subnetwork'], pulumi.decodeString),
      target: pulumi.decodeOptional(map['target'], pulumi.decodeString),
    );
  }
}
