// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_server_licensing_settings.dart';
import 'sql_server_licensing_settings.dart';
import 'virtualization_software_settings.dart';
import 'windows_server_licensing_settings.dart';

/// Compute settings.
class const ComputeSettings({
  /// Hyperthread core to memory ratio.
  required final pulumi.Input<double> hyperthreadCoreToMemoryRatio,

  /// Compute Price.
  required final pulumi.Input<double> price,

  /// Linux Rhel Server licensing settings.
  required final pulumi.Input<LinuxServerLicensingSettings>
  rhelLinuxServerLicensing,

  /// SQL Server licensing settings.
  required final pulumi.Input<List<SqlServerLicensingSettings>>
  sqlServerLicensing,

  /// Linux Suse Server licensing settings.
  required final pulumi.Input<LinuxServerLicensingSettings>
  suseLinuxServerLicensing,

  /// Virtualization software settings.
  required final pulumi.Input<VirtualizationSoftwareSettings>
  virtualizationSoftwareSettings,

  /// Windows Server licensing settings.
  required final pulumi.Input<WindowsServerLicensingSettings>
  windowsServerLicensing,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hyperthreadCoreToMemoryRatio': hyperthreadCoreToMemoryRatio,
      'price': price,
      'rhelLinuxServerLicensing':
          pulumi.Input.mapInputValue<
            LinuxServerLicensingSettings,
            Map<String, dynamic>
          >(rhelLinuxServerLicensing, (value) => value.toMap()),
      'sqlServerLicensing':
          pulumi.Input.mapInputValue<
            List<SqlServerLicensingSettings>,
            List<Map<String, dynamic>>
          >(
            sqlServerLicensing,
            (value) =>
                pulumi.Input.encodeList<
                  SqlServerLicensingSettings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'suseLinuxServerLicensing':
          pulumi.Input.mapInputValue<
            LinuxServerLicensingSettings,
            Map<String, dynamic>
          >(suseLinuxServerLicensing, (value) => value.toMap()),
      'virtualizationSoftwareSettings':
          pulumi.Input.mapInputValue<
            VirtualizationSoftwareSettings,
            Map<String, dynamic>
          >(virtualizationSoftwareSettings, (value) => value.toMap()),
      'windowsServerLicensing':
          pulumi.Input.mapInputValue<
            WindowsServerLicensingSettings,
            Map<String, dynamic>
          >(windowsServerLicensing, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hyperthreadCoreToMemoryRatio: pulumi.decodeInput(
        map['hyperthreadCoreToMemoryRatio'],
        pulumi.decodeNumber,
      ),
      price: pulumi.decodeInput(map['price'], pulumi.decodeNumber),
      rhelLinuxServerLicensing: pulumi.decodeObjectInput(
        map['rhelLinuxServerLicensing'],
        LinuxServerLicensingSettings.fromMap,
      ),
      sqlServerLicensing: pulumi.decodeInput(
        map['sqlServerLicensing'],
        (value) =>
            pulumi.decodeObjectList(value, SqlServerLicensingSettings.fromMap),
      ),
      suseLinuxServerLicensing: pulumi.decodeObjectInput(
        map['suseLinuxServerLicensing'],
        LinuxServerLicensingSettings.fromMap,
      ),
      virtualizationSoftwareSettings: pulumi.decodeObjectInput(
        map['virtualizationSoftwareSettings'],
        VirtualizationSoftwareSettings.fromMap,
      ),
      windowsServerLicensing: pulumi.decodeObjectInput(
        map['windowsServerLicensing'],
        WindowsServerLicensingSettings.fromMap,
      ),
    );
  }
}
