// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrainingJobInputDataConfigDataSourceFileSystemDataSource({
  /// Full path to the directory on the file system.
  required final pulumi.Input<String> directoryPath,

  /// Access mode for the file system. Valid values: `ro`, `rw`.
  required final pulumi.Input<String> fileSystemAccessMode,

  /// File system ID.
  required final pulumi.Input<String> fileSystemId,

  /// File system type. Valid values: `EFS`, `FSxLustre`.
  required final pulumi.Input<String> fileSystemType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directoryPath': directoryPath,
      'fileSystemAccessMode': fileSystemAccessMode,
      'fileSystemId': fileSystemId,
      'fileSystemType': fileSystemType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directoryPath: pulumi.decodeInput(
        map['directoryPath'],
        pulumi.decodeString,
      ),
      fileSystemAccessMode: pulumi.decodeInput(
        map['fileSystemAccessMode'],
        pulumi.decodeString,
      ),
      fileSystemId: pulumi.decodeInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      fileSystemType: pulumi.decodeInput(
        map['fileSystemType'],
        pulumi.decodeString,
      ),
    );
  }
}
