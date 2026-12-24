// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_global_forwarding_rule_metadata_filter.dart';
import 'get_global_forwarding_rule_service_directory_registration.dart';

/// Result data returned by getGlobalForwardingRule.
class const GetGlobalForwardingRuleResult({
  final bool? allowPscGlobalAccess,
  final String? backendService,
  final String? baseForwardingRule,
  final String? deletionPolicy,
  final String? description,
  final Map<String, String>? effectiveLabels,
  final String? externalManagedBackendBucketMigrationState,
  final double? externalManagedBackendBucketMigrationTestingPercentage,
  final int? forwardingRuleId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? ipAddress,
  final List<String>? ipAddresses,
  final String? ipProtocol,
  final String? ipVersion,
  final String? labelFingerprint,
  final Map<String, String>? labels,
  final String? loadBalancingScheme,
  final List<GetGlobalForwardingRuleMetadataFilter>? metadataFilters,
  final String? name,
  final String? network,
  final String? networkTier,
  final bool? noAutomateDnsZone,
  final String? portRange,
  final String? project,
  final String? pscConnectionId,
  final String? pscConnectionStatus,
  final Map<String, String>? pulumiLabels,
  final String? selfLink,
  final List<GetGlobalForwardingRuleServiceDirectoryRegistration>?
  serviceDirectoryRegistrations,
  final List<String>? sourceIpRanges,
  final String? subnetwork,
  final String? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPscGlobalAccess': ?allowPscGlobalAccess,
      'backendService': ?backendService,
      'baseForwardingRule': ?baseForwardingRule,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'externalManagedBackendBucketMigrationState':
          ?externalManagedBackendBucketMigrationState,
      'externalManagedBackendBucketMigrationTestingPercentage':
          ?externalManagedBackendBucketMigrationTestingPercentage,
      'forwardingRuleId': ?forwardingRuleId,
      'id': ?id,
      'ipAddress': ?ipAddress,
      'ipAddresses': ?ipAddresses,
      'ipProtocol': ?ipProtocol,
      'ipVersion': ?ipVersion,
      'labelFingerprint': ?labelFingerprint,
      'labels': ?labels,
      'loadBalancingScheme': ?loadBalancingScheme,
      'metadataFilters': ?switch (metadataFilters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGlobalForwardingRuleMetadataFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'network': ?network,
      'networkTier': ?networkTier,
      'noAutomateDnsZone': ?noAutomateDnsZone,
      'portRange': ?portRange,
      'project': ?project,
      'pscConnectionId': ?pscConnectionId,
      'pscConnectionStatus': ?pscConnectionStatus,
      'pulumiLabels': ?pulumiLabels,
      'selfLink': ?selfLink,
      'serviceDirectoryRegistrations': ?switch (serviceDirectoryRegistrations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGlobalForwardingRuleServiceDirectoryRegistration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sourceIpRanges': ?sourceIpRanges,
      'subnetwork': ?subnetwork,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      externalManagedBackendBucketMigrationState: pulumi.decodeOptional(
        map['externalManagedBackendBucketMigrationState'],
        pulumi.decodeString,
      ),
      externalManagedBackendBucketMigrationTestingPercentage: pulumi
          .decodeOptional(
            map['externalManagedBackendBucketMigrationTestingPercentage'],
            pulumi.decodeNumber,
          ),
      forwardingRuleId: pulumi.decodeOptional(
        map['forwardingRuleId'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      ipAddresses: pulumi.decodeOptional(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipProtocol: pulumi.decodeOptional(map['ipProtocol'], pulumi.decodeString),
      ipVersion: pulumi.decodeOptional(map['ipVersion'], pulumi.decodeString),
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
      metadataFilters: pulumi.decodeOptional(
        map['metadataFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGlobalForwardingRuleMetadataFilter.fromMap,
        ),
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
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      serviceDirectoryRegistrations: pulumi.decodeOptional(
        map['serviceDirectoryRegistrations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGlobalForwardingRuleServiceDirectoryRegistration.fromMap,
        ),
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
