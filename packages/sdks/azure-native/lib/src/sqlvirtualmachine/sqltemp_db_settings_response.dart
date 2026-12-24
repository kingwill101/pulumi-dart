// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Set tempDb storage settings for SQL Server.
class const SQLTempDbSettingsResponse({
  /// SQL Server tempdb data file count
  final pulumi.Input<int?>? dataFileCount,

  /// SQL Server tempdb data file size
  final pulumi.Input<int?>? dataFileSize,

  /// SQL Server tempdb data file autoGrowth size
  final pulumi.Input<int?>? dataGrowth,

  /// SQL Server default file path
  final pulumi.Input<String?>? defaultFilePath,

  /// SQL Server tempdb log file size
  final pulumi.Input<int?>? logFileSize,

  /// SQL Server tempdb log file autoGrowth size
  final pulumi.Input<int?>? logGrowth,

  /// Logical Unit Numbers for the disks.
  final pulumi.Input<List<int>?>? luns,

  /// SQL Server tempdb persist folder choice
  final pulumi.Input<bool?>? persistFolder,

  /// SQL Server tempdb persist folder location
  final pulumi.Input<String?>? persistFolderPath,

  /// Use storage pool to build a drive if true or not provided
  final pulumi.Input<bool?>? useStoragePool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataFileCount': ?dataFileCount,
      'dataFileSize': ?dataFileSize,
      'dataGrowth': ?dataGrowth,
      'defaultFilePath': ?defaultFilePath,
      'logFileSize': ?logFileSize,
      'logGrowth': ?logGrowth,
      'luns': ?luns,
      'persistFolder': ?persistFolder,
      'persistFolderPath': ?persistFolderPath,
      'useStoragePool': ?useStoragePool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataFileCount: pulumi.decodeOptionalInput(
        map['dataFileCount'],
        pulumi.decodeInt,
      ),
      dataFileSize: pulumi.decodeOptionalInput(
        map['dataFileSize'],
        pulumi.decodeInt,
      ),
      dataGrowth: pulumi.decodeOptionalInput(
        map['dataGrowth'],
        pulumi.decodeInt,
      ),
      defaultFilePath: pulumi.decodeOptionalInput(
        map['defaultFilePath'],
        pulumi.decodeString,
      ),
      logFileSize: pulumi.decodeOptionalInput(
        map['logFileSize'],
        pulumi.decodeInt,
      ),
      logGrowth: pulumi.decodeOptionalInput(map['logGrowth'], pulumi.decodeInt),
      luns: pulumi.decodeOptionalInput(
        map['luns'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      persistFolder: pulumi.decodeOptionalInput(
        map['persistFolder'],
        pulumi.decodeBool,
      ),
      persistFolderPath: pulumi.decodeOptionalInput(
        map['persistFolderPath'],
        pulumi.decodeString,
      ),
      useStoragePool: pulumi.decodeOptionalInput(
        map['useStoragePool'],
        pulumi.decodeBool,
      ),
    );
  }
}
