// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_autonomous_database_property.dart';
import 'get_autonomous_database_source_config.dart';

/// Result data returned by getAutonomousDatabase.
class const GetAutonomousDatabaseResult({
  final String? adminPassword,
  final String? autonomousDatabaseId,
  final String? cidr,
  final String? createTime,
  final String? database,
  final String? deletionPolicy,
  final bool? deletionProtection,
  final List<String>? disasterRecoverySupportedLocations,
  final String? displayName,
  final Map<String, String>? effectiveLabels,
  final String? entitlementId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,
  final String? location,
  final String? name,
  final String? network,
  final String? odbNetwork,
  final String? odbSubnet,
  final List<String>? peerAutonomousDatabases,
  final String? project,
  final List<GetAutonomousDatabaseProperty>? properties,
  final Map<String, String>? pulumiLabels,
  final List<GetAutonomousDatabaseSourceConfig>? sourceConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminPassword': ?adminPassword,
      'autonomousDatabaseId': ?autonomousDatabaseId,
      'cidr': ?cidr,
      'createTime': ?createTime,
      'database': ?database,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'disasterRecoverySupportedLocations': ?disasterRecoverySupportedLocations,
      'displayName': ?displayName,
      'effectiveLabels': ?effectiveLabels,
      'entitlementId': ?entitlementId,
      'id': ?id,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'network': ?network,
      'odbNetwork': ?odbNetwork,
      'odbSubnet': ?odbSubnet,
      'peerAutonomousDatabases': ?peerAutonomousDatabases,
      'project': ?project,
      'properties': ?switch (properties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAutonomousDatabaseProperty,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'pulumiLabels': ?pulumiLabels,
      'sourceConfigs': ?switch (sourceConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAutonomousDatabaseSourceConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminPassword: pulumi.decodeOptional(
        map['adminPassword'],
        pulumi.decodeString,
      ),
      autonomousDatabaseId: pulumi.decodeOptional(
        map['autonomousDatabaseId'],
        pulumi.decodeString,
      ),
      cidr: pulumi.decodeOptional(map['cidr'], pulumi.decodeString),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      database: pulumi.decodeOptional(map['database'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      disasterRecoverySupportedLocations: pulumi.decodeOptional(
        map['disasterRecoverySupportedLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      entitlementId: pulumi.decodeOptional(
        map['entitlementId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      odbNetwork: pulumi.decodeOptional(map['odbNetwork'], pulumi.decodeString),
      odbSubnet: pulumi.decodeOptional(map['odbSubnet'], pulumi.decodeString),
      peerAutonomousDatabases: pulumi.decodeOptional(
        map['peerAutonomousDatabases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      properties: pulumi.decodeOptional(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabaseProperty.fromMap,
        ),
      ),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      sourceConfigs: pulumi.decodeOptional(
        map['sourceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabaseSourceConfig.fromMap,
        ),
      ),
    );
  }
}
