// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_storage_configuration_data_settings.dart';
import 'virtual_machine_storage_configuration_log_settings.dart';
import 'virtual_machine_storage_configuration_temp_db_settings.dart';

class const VirtualMachineStorageConfiguration({
  /// A `storageSettings` block as defined below.
  final pulumi.Input<VirtualMachineStorageConfigurationDataSettings?>?
  dataSettings,

  /// The type of disk configuration to apply to the SQL Server. Valid values include `NEW`, `EXTEND`, or `ADD`.
  required final pulumi.Input<String> diskType,

  /// A `storageSettings` block as defined below.
  final pulumi.Input<VirtualMachineStorageConfigurationLogSettings?>?
  logSettings,

  /// The type of storage workload. Valid values include `GENERAL`, `OLTP`, or `DW`.
  required final pulumi.Input<String> storageWorkloadType,

  /// Specifies whether to set system databases (except tempDb) location to newly created data storage. Possible values are `true` and `false`. Defaults to `false`.
  final pulumi.Input<bool?>? systemDbOnDataDiskEnabled,

  /// An `tempDbSettings` block as defined below.
  final pulumi.Input<VirtualMachineStorageConfigurationTempDbSettings?>?
  tempDbSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSettings':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineStorageConfigurationDataSettings,
            Map<String, dynamic>
          >(dataSettings, (value) => value.toMap()),
      'diskType': diskType,
      'logSettings':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineStorageConfigurationLogSettings,
            Map<String, dynamic>
          >(logSettings, (value) => value.toMap()),
      'storageWorkloadType': storageWorkloadType,
      'systemDbOnDataDiskEnabled': ?systemDbOnDataDiskEnabled,
      'tempDbSettings':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineStorageConfigurationTempDbSettings,
            Map<String, dynamic>
          >(tempDbSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSettings: pulumi.decodeOptionalObjectInput(
        map['dataSettings'],
        VirtualMachineStorageConfigurationDataSettings.fromMap,
      ),
      diskType: pulumi.decodeInput(map['diskType'], pulumi.decodeString),
      logSettings: pulumi.decodeOptionalObjectInput(
        map['logSettings'],
        VirtualMachineStorageConfigurationLogSettings.fromMap,
      ),
      storageWorkloadType: pulumi.decodeInput(
        map['storageWorkloadType'],
        pulumi.decodeString,
      ),
      systemDbOnDataDiskEnabled: pulumi.decodeOptionalInput(
        map['systemDbOnDataDiskEnabled'],
        pulumi.decodeBool,
      ),
      tempDbSettings: pulumi.decodeOptionalObjectInput(
        map['tempDbSettings'],
        VirtualMachineStorageConfigurationTempDbSettings.fromMap,
      ),
    );
  }
}
