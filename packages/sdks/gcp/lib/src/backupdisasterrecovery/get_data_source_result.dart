// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_source_backup_config_info.dart';
import 'get_data_source_data_source_backup_appliance_application.dart';
import 'get_data_source_data_source_gcp_resource.dart';

/// Result data returned by getDataSource.
class const GetDataSourceResult({
  final bool? backupBlockedByVaultAccessRestriction,
  final List<GetDataSourceBackupConfigInfo>? backupConfigInfos,
  final String? backupCount,
  final String? backupVaultId,
  final String? configState,
  final String? createTime,
  final List<GetDataSourceDataSourceBackupApplianceApplication>?
  dataSourceBackupApplianceApplications,
  final List<GetDataSourceDataSourceGcpResource>? dataSourceGcpResources,
  final String? dataSourceId,
  final String? etag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,
  final String? location,
  final String? name,
  final String? project,
  final String? state,
  final String? totalStoredBytes,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupBlockedByVaultAccessRestriction':
          ?backupBlockedByVaultAccessRestriction,
      'backupConfigInfos': ?switch (backupConfigInfos) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDataSourceBackupConfigInfo,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'backupCount': ?backupCount,
      'backupVaultId': ?backupVaultId,
      'configState': ?configState,
      'createTime': ?createTime,
      'dataSourceBackupApplianceApplications':
          ?switch (dataSourceBackupApplianceApplications) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetDataSourceDataSourceBackupApplianceApplication,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'dataSourceGcpResources': ?switch (dataSourceGcpResources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDataSourceDataSourceGcpResource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dataSourceId': ?dataSourceId,
      'etag': ?etag,
      'id': ?id,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'state': ?state,
      'totalStoredBytes': ?totalStoredBytes,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupBlockedByVaultAccessRestriction: pulumi.decodeOptional(
        map['backupBlockedByVaultAccessRestriction'],
        pulumi.decodeBool,
      ),
      backupConfigInfos: pulumi.decodeOptional(
        map['backupConfigInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSourceBackupConfigInfo.fromMap,
        ),
      ),
      backupCount: pulumi.decodeOptional(
        map['backupCount'],
        pulumi.decodeString,
      ),
      backupVaultId: pulumi.decodeOptional(
        map['backupVaultId'],
        pulumi.decodeString,
      ),
      configState: pulumi.decodeOptional(
        map['configState'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dataSourceBackupApplianceApplications: pulumi.decodeOptional(
        map['dataSourceBackupApplianceApplications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSourceDataSourceBackupApplianceApplication.fromMap,
        ),
      ),
      dataSourceGcpResources: pulumi.decodeOptional(
        map['dataSourceGcpResources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSourceDataSourceGcpResource.fromMap,
        ),
      ),
      dataSourceId: pulumi.decodeOptional(
        map['dataSourceId'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      totalStoredBytes: pulumi.decodeOptional(
        map['totalStoredBytes'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
