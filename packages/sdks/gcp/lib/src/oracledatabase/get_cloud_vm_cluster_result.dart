// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_vm_cluster_identity_connector.dart';
import 'get_cloud_vm_cluster_property.dart';

/// Result data returned by getCloudVmCluster.
class const GetCloudVmClusterResult({
  final String? backupOdbSubnet,
  final String? backupSubnetCidr,
  final String? cidr,
  final String? cloudVmClusterId,
  final String? createTime,
  final String? deletionPolicy,
  final bool? deletionProtection,
  final String? displayName,
  final Map<String, String>? effectiveLabels,
  final String? exadataInfrastructure,
  final String? exascaleDbStorageVault,
  final String? gcpOracleZone,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetCloudVmClusterIdentityConnector>? identityConnectors,
  final Map<String, String>? labels,
  final String? location,
  final String? name,
  final String? network,
  final String? odbDnsZone,
  final String? odbNetwork,
  final String? odbSubnet,
  final String? project,
  final List<GetCloudVmClusterProperty>? properties,
  final Map<String, String>? pulumiLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupOdbSubnet': ?backupOdbSubnet,
      'backupSubnetCidr': ?backupSubnetCidr,
      'cidr': ?cidr,
      'cloudVmClusterId': ?cloudVmClusterId,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'displayName': ?displayName,
      'effectiveLabels': ?effectiveLabels,
      'exadataInfrastructure': ?exadataInfrastructure,
      'exascaleDbStorageVault': ?exascaleDbStorageVault,
      'gcpOracleZone': ?gcpOracleZone,
      'id': ?id,
      'identityConnectors': ?switch (identityConnectors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCloudVmClusterIdentityConnector,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'network': ?network,
      'odbDnsZone': ?odbDnsZone,
      'odbNetwork': ?odbNetwork,
      'odbSubnet': ?odbSubnet,
      'project': ?project,
      'properties': ?switch (properties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCloudVmClusterProperty,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'pulumiLabels': ?pulumiLabels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupOdbSubnet: pulumi.decodeOptional(
        map['backupOdbSubnet'],
        pulumi.decodeString,
      ),
      backupSubnetCidr: pulumi.decodeOptional(
        map['backupSubnetCidr'],
        pulumi.decodeString,
      ),
      cidr: pulumi.decodeOptional(map['cidr'], pulumi.decodeString),
      cloudVmClusterId: pulumi.decodeOptional(
        map['cloudVmClusterId'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      exadataInfrastructure: pulumi.decodeOptional(
        map['exadataInfrastructure'],
        pulumi.decodeString,
      ),
      exascaleDbStorageVault: pulumi.decodeOptional(
        map['exascaleDbStorageVault'],
        pulumi.decodeString,
      ),
      gcpOracleZone: pulumi.decodeOptional(
        map['gcpOracleZone'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityConnectors: pulumi.decodeOptional(
        map['identityConnectors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudVmClusterIdentityConnector.fromMap,
        ),
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      odbDnsZone: pulumi.decodeOptional(map['odbDnsZone'], pulumi.decodeString),
      odbNetwork: pulumi.decodeOptional(map['odbNetwork'], pulumi.decodeString),
      odbSubnet: pulumi.decodeOptional(map['odbSubnet'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      properties: pulumi.decodeOptional(
        map['properties'],
        (value) =>
            pulumi.decodeObjectList(value, GetCloudVmClusterProperty.fromMap),
      ),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
