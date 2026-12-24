// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_sources_data_source_backup_config_info.dart';
import 'get_data_sources_data_source_data_source_backup_appliance_application.dart';
import 'get_data_sources_data_source_data_source_gcp_resource.dart';

class const GetDataSourcesDataSource({
  /// This field is set to true if the backup is blocked by vault access restriction.
  required final pulumi.Input<bool> backupBlockedByVaultAccessRestriction,

  /// An object containing information about the backup configuration.
  required final pulumi.Input<List<GetDataSourcesDataSourceBackupConfigInfo>>
  backupConfigInfos,

  /// Number of backups in the data source.
  required final pulumi.Input<String> backupCount,

  /// The configuration state of the DataSource.
  required final pulumi.Input<String> configState,

  /// Timestamp of when the DataSource was created.
  required final pulumi.Input<String> createTime,

  /// The backed up resource is a backup appliance application.
  required final pulumi.Input<
    List<GetDataSourcesDataSourceDataSourceBackupApplianceApplication>
  >
  dataSourceBackupApplianceApplications,

  /// An object containing details about the underlying GCP resource being backed up.
  required final pulumi.Input<
    List<GetDataSourcesDataSourceDataSourceGcpResource>
  >
  dataSourceGcpResources,

  /// Server specified ETag for the ManagementServer resource to prevent simultaneous updates from overwiting each other.
  required final pulumi.Input<String> etag,

  /// Resource labels to represent user provided metadata.
  required final pulumi.Input<Map<String, String>> labels,

  /// The full resource name of the DataSource, in the format projects/{project}/locations/{location}/backupVaults/{backupVaultId}/dataSources/{dataSourceId}.
  required final pulumi.Input<String> name,

  /// The current state of the DataSource (e.g., ACTIVE, CREATING, DELETING).
  required final pulumi.Input<String> state,

  /// The number of bytes (metadata and data) stored in this datasource.
  required final pulumi.Input<String> totalStoredBytes,

  /// Timestamp of when the DataSource was last updated.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupBlockedByVaultAccessRestriction':
          backupBlockedByVaultAccessRestriction,
      'backupConfigInfos':
          pulumi.Input.mapInputValue<
            List<GetDataSourcesDataSourceBackupConfigInfo>,
            List<Map<String, dynamic>>
          >(
            backupConfigInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSourcesDataSourceBackupConfigInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'backupCount': backupCount,
      'configState': configState,
      'createTime': createTime,
      'dataSourceBackupApplianceApplications':
          pulumi.Input.mapInputValue<
            List<GetDataSourcesDataSourceDataSourceBackupApplianceApplication>,
            List<Map<String, dynamic>>
          >(
            dataSourceBackupApplianceApplications,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSourcesDataSourceDataSourceBackupApplianceApplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataSourceGcpResources':
          pulumi.Input.mapInputValue<
            List<GetDataSourcesDataSourceDataSourceGcpResource>,
            List<Map<String, dynamic>>
          >(
            dataSourceGcpResources,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSourcesDataSourceDataSourceGcpResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': etag,
      'labels': labels,
      'name': name,
      'state': state,
      'totalStoredBytes': totalStoredBytes,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupBlockedByVaultAccessRestriction: pulumi.decodeInput(
        map['backupBlockedByVaultAccessRestriction'],
        pulumi.decodeBool,
      ),
      backupConfigInfos: pulumi.decodeInput(
        map['backupConfigInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSourcesDataSourceBackupConfigInfo.fromMap,
        ),
      ),
      backupCount: pulumi.decodeInput(map['backupCount'], pulumi.decodeString),
      configState: pulumi.decodeInput(map['configState'], pulumi.decodeString),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      dataSourceBackupApplianceApplications: pulumi.decodeInput(
        map['dataSourceBackupApplianceApplications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSourcesDataSourceDataSourceBackupApplianceApplication.fromMap,
        ),
      ),
      dataSourceGcpResources: pulumi.decodeInput(
        map['dataSourceGcpResources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSourcesDataSourceDataSourceGcpResource.fromMap,
        ),
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      totalStoredBytes: pulumi.decodeInput(
        map['totalStoredBytes'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
