// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatasetParquetAzureBlobFsLocation({
  /// Is the `fileSystem` using dynamic expression, function or system variables? Defaults to `false`.
  final pulumi.Input<bool?>? dynamicFileSystemEnabled,

  /// Is the `filename` using dynamic expression, function or system variables? Defaults to `false`.
  final pulumi.Input<bool?>? dynamicFilenameEnabled,

  /// Is the `path` using dynamic expression, function or system variables? Defaults to `false`.
  final pulumi.Input<bool?>? dynamicPathEnabled,

  /// The container on the Azure Data Lake Storage Account hosting the file.
  final pulumi.Input<String?>? fileSystem,

  /// The filename of the file on the Azure Data Lake Storage Account.
  final pulumi.Input<String?>? filename,

  /// The folder path to the file on the Azure Data Lake Storage Account.
  final pulumi.Input<String?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dynamicFileSystemEnabled': ?dynamicFileSystemEnabled,
      'dynamicFilenameEnabled': ?dynamicFilenameEnabled,
      'dynamicPathEnabled': ?dynamicPathEnabled,
      'fileSystem': ?fileSystem,
      'filename': ?filename,
      'path': ?path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dynamicFileSystemEnabled: pulumi.decodeOptionalInput(
        map['dynamicFileSystemEnabled'],
        pulumi.decodeBool,
      ),
      dynamicFilenameEnabled: pulumi.decodeOptionalInput(
        map['dynamicFilenameEnabled'],
        pulumi.decodeBool,
      ),
      dynamicPathEnabled: pulumi.decodeOptionalInput(
        map['dynamicPathEnabled'],
        pulumi.decodeBool,
      ),
      fileSystem: pulumi.decodeOptionalInput(
        map['fileSystem'],
        pulumi.decodeString,
      ),
      filename: pulumi.decodeOptionalInput(
        map['filename'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
    );
  }
}
