// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'volume_backups_response.dart';

/// Result data returned by getBackupPolicy.
class const GetBackupPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Backup Policy GUID ID
  final String? backupPolicyId,

  /// Daily backups count to keep
  final int? dailyBackupsToKeep,

  /// The property to decide policy is enabled or not
  final bool? enabled,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// Monthly backups count to keep
  final int? monthlyBackupsToKeep,

  /// The name of the resource
  final String? name,

  /// Azure lifecycle management
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// A list of volumes assigned to this policy
  final List<VolumeBackupsResponse>? volumeBackups,

  /// Volumes using current backup policy
  final int? volumesAssigned,

  /// Weekly backups count to keep
  final int? weeklyBackupsToKeep,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'backupPolicyId': ?backupPolicyId,
      'dailyBackupsToKeep': ?dailyBackupsToKeep,
      'enabled': ?enabled,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'monthlyBackupsToKeep': ?monthlyBackupsToKeep,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'volumeBackups': ?switch (volumeBackups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<VolumeBackupsResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'volumesAssigned': ?volumesAssigned,
      'weeklyBackupsToKeep': ?weeklyBackupsToKeep,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      backupPolicyId: pulumi.decodeOptional(
        map['backupPolicyId'],
        pulumi.decodeString,
      ),
      dailyBackupsToKeep: pulumi.decodeOptional(
        map['dailyBackupsToKeep'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      monthlyBackupsToKeep: pulumi.decodeOptional(
        map['monthlyBackupsToKeep'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      volumeBackups: pulumi.decodeOptional(
        map['volumeBackups'],
        (value) =>
            pulumi.decodeObjectList(value, VolumeBackupsResponse.fromMap),
      ),
      volumesAssigned: pulumi.decodeOptional(
        map['volumesAssigned'],
        pulumi.decodeInt,
      ),
      weeklyBackupsToKeep: pulumi.decodeOptional(
        map['weeklyBackupsToKeep'],
        pulumi.decodeInt,
      ),
    );
  }
}
