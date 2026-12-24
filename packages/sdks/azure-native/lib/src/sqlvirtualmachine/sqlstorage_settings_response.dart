// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Set disk storage settings for SQL Server.
class const SQLStorageSettingsResponse({
  /// SQL Server default file path
  final pulumi.Input<String?>? defaultFilePath,

  /// Logical Unit Numbers for the disks.
  final pulumi.Input<List<int>?>? luns,

  /// Use storage pool to build a drive if true or not provided
  final pulumi.Input<bool?>? useStoragePool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultFilePath': ?defaultFilePath,
      'luns': ?luns,
      'useStoragePool': ?useStoragePool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultFilePath: pulumi.decodeOptionalInput(
        map['defaultFilePath'],
        pulumi.decodeString,
      ),
      luns: pulumi.decodeOptionalInput(
        map['luns'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      useStoragePool: pulumi.decodeOptionalInput(
        map['useStoragePool'],
        pulumi.decodeBool,
      ),
    );
  }
}
