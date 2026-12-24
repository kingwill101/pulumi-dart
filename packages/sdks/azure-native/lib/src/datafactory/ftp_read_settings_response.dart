// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Ftp read settings.
class const FtpReadSettingsResponse({
  /// Indicates whether the source files need to be deleted after copy completion. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? deleteFilesAfterCompletion,

  /// If true, disable parallel reading within each file. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableChunking,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// Indicates whether to enable partition discovery. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? enablePartitionDiscovery,

  /// Point to a text file that lists each file (relative path to the path configured in the dataset) that you want to copy. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? fileListPath,

  /// The maximum concurrent connection count for the source data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Specify the root path where partition discovery starts from. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? partitionRootPath,

  /// If true, files under the folder path will be read recursively. Default is true. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? recursive,

  /// The read setting type.
  /// Expected value is 'FtpReadSettings'.
  required final pulumi.Input<String> type,

  /// Specify whether to use binary transfer mode for FTP stores. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? useBinaryTransfer,

  /// Ftp wildcardFileName. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? wildcardFileName,

  /// Ftp wildcardFolderPath. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? wildcardFolderPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteFilesAfterCompletion': ?deleteFilesAfterCompletion,
      'disableChunking': ?disableChunking,
      'disableMetricsCollection': ?disableMetricsCollection,
      'enablePartitionDiscovery': ?enablePartitionDiscovery,
      'fileListPath': ?fileListPath,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'partitionRootPath': ?partitionRootPath,
      'recursive': ?recursive,
      'type': type,
      'useBinaryTransfer': ?useBinaryTransfer,
      'wildcardFileName': ?wildcardFileName,
      'wildcardFolderPath': ?wildcardFolderPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteFilesAfterCompletion: pulumi.decodeOptionalInput(
        map['deleteFilesAfterCompletion'],
        (value) => value,
      ),
      disableChunking: pulumi.decodeOptionalInput(
        map['disableChunking'],
        (value) => value,
      ),
      disableMetricsCollection: pulumi.decodeOptionalInput(
        map['disableMetricsCollection'],
        (value) => value,
      ),
      enablePartitionDiscovery: pulumi.decodeOptionalInput(
        map['enablePartitionDiscovery'],
        (value) => value,
      ),
      fileListPath: pulumi.decodeOptionalInput(
        map['fileListPath'],
        (value) => value,
      ),
      maxConcurrentConnections: pulumi.decodeOptionalInput(
        map['maxConcurrentConnections'],
        (value) => value,
      ),
      partitionRootPath: pulumi.decodeOptionalInput(
        map['partitionRootPath'],
        (value) => value,
      ),
      recursive: pulumi.decodeOptionalInput(map['recursive'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      useBinaryTransfer: pulumi.decodeOptionalInput(
        map['useBinaryTransfer'],
        (value) => value,
      ),
      wildcardFileName: pulumi.decodeOptionalInput(
        map['wildcardFileName'],
        (value) => value,
      ),
      wildcardFolderPath: pulumi.decodeOptionalInput(
        map['wildcardFolderPath'],
        (value) => value,
      ),
    );
  }
}
