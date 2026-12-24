// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure data lake store read settings.
class const AzureDataLakeStoreReadSettingsResponse({
  /// Indicates whether the source files need to be deleted after copy completion. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? deleteFilesAfterCompletion,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// Indicates whether to enable partition discovery. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? enablePartitionDiscovery,

  /// Point to a text file that lists each file (relative path to the path configured in the dataset) that you want to copy. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? fileListPath,

  /// Lists files after the value (exclusive) based on file/folder names’ lexicographical order. Applies under the folderPath in data set, and filter files/sub-folders under the folderPath. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? listAfter,

  /// Lists files before the value (inclusive) based on file/folder names’ lexicographical order. Applies under the folderPath in data set, and filter files/sub-folders under the folderPath. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? listBefore,

  /// The maximum concurrent connection count for the source data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// The end of file's modified datetime. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? modifiedDatetimeEnd,

  /// The start of file's modified datetime. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? modifiedDatetimeStart,

  /// Specify the root path where partition discovery starts from. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? partitionRootPath,

  /// If true, files under the folder path will be read recursively. Default is true. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? recursive,

  /// The read setting type.
  /// Expected value is 'AzureDataLakeStoreReadSettings'.
  required final pulumi.Input<String> type,

  /// ADLS wildcardFileName. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? wildcardFileName,

  /// ADLS wildcardFolderPath. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? wildcardFolderPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteFilesAfterCompletion': ?deleteFilesAfterCompletion,
      'disableMetricsCollection': ?disableMetricsCollection,
      'enablePartitionDiscovery': ?enablePartitionDiscovery,
      'fileListPath': ?fileListPath,
      'listAfter': ?listAfter,
      'listBefore': ?listBefore,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'modifiedDatetimeEnd': ?modifiedDatetimeEnd,
      'modifiedDatetimeStart': ?modifiedDatetimeStart,
      'partitionRootPath': ?partitionRootPath,
      'recursive': ?recursive,
      'type': type,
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
      listAfter: pulumi.decodeOptionalInput(map['listAfter'], (value) => value),
      listBefore: pulumi.decodeOptionalInput(
        map['listBefore'],
        (value) => value,
      ),
      maxConcurrentConnections: pulumi.decodeOptionalInput(
        map['maxConcurrentConnections'],
        (value) => value,
      ),
      modifiedDatetimeEnd: pulumi.decodeOptionalInput(
        map['modifiedDatetimeEnd'],
        (value) => value,
      ),
      modifiedDatetimeStart: pulumi.decodeOptionalInput(
        map['modifiedDatetimeStart'],
        (value) => value,
      ),
      partitionRootPath: pulumi.decodeOptionalInput(
        map['partitionRootPath'],
        (value) => value,
      ),
      recursive: pulumi.decodeOptionalInput(map['recursive'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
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
