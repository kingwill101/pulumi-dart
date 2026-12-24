// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineStorageConfigurationTempDbSettings({
  /// The SQL Server default file count. This value defaults to `8`
  final pulumi.Input<int?>? dataFileCount,

  /// The SQL Server default file size - This value defaults to `512`
  final pulumi.Input<int?>? dataFileGrowthInMb,

  /// The SQL Server default file size - This value defaults to `256`
  final pulumi.Input<int?>? dataFileSizeMb,

  /// The SQL Server default path
  required final pulumi.Input<String> defaultFilePath,

  /// The SQL Server default file size - This value defaults to `512`
  final pulumi.Input<int?>? logFileGrowthMb,

  /// The SQL Server default file size - This value defaults to `256`
  final pulumi.Input<int?>? logFileSizeMb,

  /// A list of Logical Unit Numbers for the disks.
  required final pulumi.Input<List<int>> luns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataFileCount': ?dataFileCount,
      'dataFileGrowthInMb': ?dataFileGrowthInMb,
      'dataFileSizeMb': ?dataFileSizeMb,
      'defaultFilePath': defaultFilePath,
      'logFileGrowthMb': ?logFileGrowthMb,
      'logFileSizeMb': ?logFileSizeMb,
      'luns': luns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataFileCount: pulumi.decodeOptionalInput(
        map['dataFileCount'],
        pulumi.decodeInt,
      ),
      dataFileGrowthInMb: pulumi.decodeOptionalInput(
        map['dataFileGrowthInMb'],
        pulumi.decodeInt,
      ),
      dataFileSizeMb: pulumi.decodeOptionalInput(
        map['dataFileSizeMb'],
        pulumi.decodeInt,
      ),
      defaultFilePath: pulumi.decodeInput(
        map['defaultFilePath'],
        pulumi.decodeString,
      ),
      logFileGrowthMb: pulumi.decodeOptionalInput(
        map['logFileGrowthMb'],
        pulumi.decodeInt,
      ),
      logFileSizeMb: pulumi.decodeOptionalInput(
        map['logFileSizeMb'],
        pulumi.decodeInt,
      ),
      luns: pulumi.decodeInput(
        map['luns'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
