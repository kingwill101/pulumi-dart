// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_exascale_db_storage_vault_property.dart';

/// Result data returned by getExascaleDbStorageVault.
class const GetExascaleDbStorageVaultResult({
  final String? createTime,
  final String? deletionPolicy,
  final bool? deletionProtection,
  final String? displayName,
  final Map<String, String>? effectiveLabels,
  final String? entitlementId,
  final String? exadataInfrastructure,
  final String? exascaleDbStorageVaultId,
  final String? gcpOracleZone,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,
  final String? location,
  final String? name,
  final String? project,
  final List<GetExascaleDbStorageVaultProperty>? properties,
  final Map<String, String>? pulumiLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'displayName': ?displayName,
      'effectiveLabels': ?effectiveLabels,
      'entitlementId': ?entitlementId,
      'exadataInfrastructure': ?exadataInfrastructure,
      'exascaleDbStorageVaultId': ?exascaleDbStorageVaultId,
      'gcpOracleZone': ?gcpOracleZone,
      'id': ?id,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'properties': ?switch (properties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetExascaleDbStorageVaultProperty,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'pulumiLabels': ?pulumiLabels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      entitlementId: pulumi.decodeOptional(
        map['entitlementId'],
        pulumi.decodeString,
      ),
      exadataInfrastructure: pulumi.decodeOptional(
        map['exadataInfrastructure'],
        pulumi.decodeString,
      ),
      exascaleDbStorageVaultId: pulumi.decodeOptional(
        map['exascaleDbStorageVaultId'],
        pulumi.decodeString,
      ),
      gcpOracleZone: pulumi.decodeOptional(
        map['gcpOracleZone'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      properties: pulumi.decodeOptional(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetExascaleDbStorageVaultProperty.fromMap,
        ),
      ),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
