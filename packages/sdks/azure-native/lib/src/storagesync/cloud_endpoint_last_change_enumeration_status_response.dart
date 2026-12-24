// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cloud endpoint change enumeration status object
class const CloudEndpointLastChangeEnumerationStatusResponse({
  /// Timestamp when change enumeration completed
  required final pulumi.Input<String> completedTimestamp,

  /// Count of directories in the namespace
  required final pulumi.Input<double> namespaceDirectoriesCount,

  /// Count of files in the namespace
  required final pulumi.Input<double> namespaceFilesCount,

  /// Namespace size in bytes
  required final pulumi.Input<double> namespaceSizeBytes,

  /// Timestamp of when change enumeration is expected to run again
  required final pulumi.Input<String> nextRunTimestamp,

  /// Timestamp when change enumeration started
  required final pulumi.Input<String> startedTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completedTimestamp': completedTimestamp,
      'namespaceDirectoriesCount': namespaceDirectoriesCount,
      'namespaceFilesCount': namespaceFilesCount,
      'namespaceSizeBytes': namespaceSizeBytes,
      'nextRunTimestamp': nextRunTimestamp,
      'startedTimestamp': startedTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completedTimestamp: pulumi.decodeInput(
        map['completedTimestamp'],
        pulumi.decodeString,
      ),
      namespaceDirectoriesCount: pulumi.decodeInput(
        map['namespaceDirectoriesCount'],
        pulumi.decodeNumber,
      ),
      namespaceFilesCount: pulumi.decodeInput(
        map['namespaceFilesCount'],
        pulumi.decodeNumber,
      ),
      namespaceSizeBytes: pulumi.decodeInput(
        map['namespaceSizeBytes'],
        pulumi.decodeNumber,
      ),
      nextRunTimestamp: pulumi.decodeInput(
        map['nextRunTimestamp'],
        pulumi.decodeString,
      ),
      startedTimestamp: pulumi.decodeInput(
        map['startedTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
