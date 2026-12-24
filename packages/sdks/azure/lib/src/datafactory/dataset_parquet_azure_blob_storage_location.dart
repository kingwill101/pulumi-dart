// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatasetParquetAzureBlobStorageLocation({
  /// The container on the Azure Blob Storage Account hosting the file.
  required final pulumi.Input<String> container,

  /// Is the `container` using dynamic expression, function or system variables? Defaults to `false`.
  final pulumi.Input<bool?>? dynamicContainerEnabled,

  /// Is the `filename` using dynamic expression, function or system variables? Defaults to `false`.
  final pulumi.Input<bool?>? dynamicFilenameEnabled,

  /// Is the `path` using dynamic expression, function or system variables? Defaults to `false`.
  final pulumi.Input<bool?>? dynamicPathEnabled,

  /// The filename of the file on the Azure Blob Storage Account.
  final pulumi.Input<String?>? filename,

  /// The folder path to the file on the Azure Blob Storage Account.
  final pulumi.Input<String?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'container': container,
      'dynamicContainerEnabled': ?dynamicContainerEnabled,
      'dynamicFilenameEnabled': ?dynamicFilenameEnabled,
      'dynamicPathEnabled': ?dynamicPathEnabled,
      'filename': ?filename,
      'path': ?path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      container: pulumi.decodeInput(map['container'], pulumi.decodeString),
      dynamicContainerEnabled: pulumi.decodeOptionalInput(
        map['dynamicContainerEnabled'],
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
      filename: pulumi.decodeOptionalInput(
        map['filename'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
    );
  }
}
