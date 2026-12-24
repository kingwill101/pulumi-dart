// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_sources_data_source_backup_config_info_backup_appliance_backup_config.dart';
import 'get_data_sources_data_source_backup_config_info_gcp_backup_config.dart';

class const GetDataSourcesDataSourceBackupConfigInfo({
  /// Configuration for an application backed up by a Backup Appliance.
  required final pulumi.Input<
    List<GetDataSourcesDataSourceBackupConfigInfoBackupApplianceBackupConfig>
  >
  backupApplianceBackupConfigs,

  /// Configuration for a Google Cloud resource.
  required final pulumi.Input<
    List<GetDataSourcesDataSourceBackupConfigInfoGcpBackupConfig>
  >
  gcpBackupConfigs,

  /// If the last backup failed, this field has the error message.
  required final pulumi.Input<Map<String, String>> lastBackupError,

  /// The state of the last backup attempt.
  required final pulumi.Input<String> lastBackupState,

  /// The consistency time of the last successful backup.
  required final pulumi.Input<String> lastSuccessfulBackupConsistencyTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupApplianceBackupConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetDataSourcesDataSourceBackupConfigInfoBackupApplianceBackupConfig
            >,
            List<Map<String, dynamic>>
          >(
            backupApplianceBackupConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSourcesDataSourceBackupConfigInfoBackupApplianceBackupConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gcpBackupConfigs':
          pulumi.Input.mapInputValue<
            List<GetDataSourcesDataSourceBackupConfigInfoGcpBackupConfig>,
            List<Map<String, dynamic>>
          >(
            gcpBackupConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSourcesDataSourceBackupConfigInfoGcpBackupConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastBackupError': lastBackupError,
      'lastBackupState': lastBackupState,
      'lastSuccessfulBackupConsistencyTime':
          lastSuccessfulBackupConsistencyTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupApplianceBackupConfigs: pulumi.decodeInput(
        map['backupApplianceBackupConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSourcesDataSourceBackupConfigInfoBackupApplianceBackupConfig
              .fromMap,
        ),
      ),
      gcpBackupConfigs: pulumi.decodeInput(
        map['gcpBackupConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSourcesDataSourceBackupConfigInfoGcpBackupConfig.fromMap,
        ),
      ),
      lastBackupError: pulumi.decodeInput(
        map['lastBackupError'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lastBackupState: pulumi.decodeInput(
        map['lastBackupState'],
        pulumi.decodeString,
      ),
      lastSuccessfulBackupConsistencyTime: pulumi.decodeInput(
        map['lastSuccessfulBackupConsistencyTime'],
        pulumi.decodeString,
      ),
    );
  }
}
