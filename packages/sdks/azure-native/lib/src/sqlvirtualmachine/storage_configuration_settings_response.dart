// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sqlstorage_settings_response.dart';
import 'sqltemp_db_settings_response.dart';

/// Storage Configurations for SQL Data, Log and TempDb.
class const StorageConfigurationSettingsResponse({
  /// Disk configuration to apply to SQL Server.
  final pulumi.Input<String?>? diskConfigurationType,

  /// SQL Server Data Storage Settings.
  final pulumi.Input<SQLStorageSettingsResponse?>? sqlDataSettings,

  /// SQL Server Log Storage Settings.
  final pulumi.Input<SQLStorageSettingsResponse?>? sqlLogSettings,

  /// SQL Server SystemDb Storage on DataPool if true.
  final pulumi.Input<bool?>? sqlSystemDbOnDataDisk,

  /// SQL Server TempDb Storage Settings.
  final pulumi.Input<SQLTempDbSettingsResponse?>? sqlTempDbSettings,

  /// Storage workload type.
  final pulumi.Input<String?>? storageWorkloadType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskConfigurationType': ?diskConfigurationType,
      'sqlDataSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SQLStorageSettingsResponse,
            Map<String, dynamic>
          >(sqlDataSettings, (value) => value.toMap()),
      'sqlLogSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SQLStorageSettingsResponse,
            Map<String, dynamic>
          >(sqlLogSettings, (value) => value.toMap()),
      'sqlSystemDbOnDataDisk': ?sqlSystemDbOnDataDisk,
      'sqlTempDbSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SQLTempDbSettingsResponse,
            Map<String, dynamic>
          >(sqlTempDbSettings, (value) => value.toMap()),
      'storageWorkloadType': ?storageWorkloadType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskConfigurationType: pulumi.decodeOptionalInput(
        map['diskConfigurationType'],
        pulumi.decodeString,
      ),
      sqlDataSettings: pulumi.decodeOptionalObjectInput(
        map['sqlDataSettings'],
        SQLStorageSettingsResponse.fromMap,
      ),
      sqlLogSettings: pulumi.decodeOptionalObjectInput(
        map['sqlLogSettings'],
        SQLStorageSettingsResponse.fromMap,
      ),
      sqlSystemDbOnDataDisk: pulumi.decodeOptionalInput(
        map['sqlSystemDbOnDataDisk'],
        pulumi.decodeBool,
      ),
      sqlTempDbSettings: pulumi.decodeOptionalObjectInput(
        map['sqlTempDbSettings'],
        SQLTempDbSettingsResponse.fromMap,
      ),
      storageWorkloadType: pulumi.decodeOptionalInput(
        map['storageWorkloadType'],
        pulumi.decodeString,
      ),
    );
  }
}
