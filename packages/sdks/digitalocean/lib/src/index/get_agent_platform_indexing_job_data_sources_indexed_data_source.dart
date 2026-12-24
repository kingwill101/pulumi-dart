// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentPlatformIndexingJobDataSourcesIndexedDataSource({
  /// Timestamp when data source completed indexing
  required final pulumi.Input<String> completedAt,

  /// UUID of the indexed data source
  required final pulumi.Input<String> dataSourceUuid,

  /// Detailed error description
  required final pulumi.Input<String> errorDetails,

  /// Error message if indexing failed
  required final pulumi.Input<String> errorMsg,

  /// Total count of items that have failed
  required final pulumi.Input<String> failedItemCount,

  /// Total count of files that have been indexed
  required final pulumi.Input<String> indexedFileCount,

  /// Total count of items that have been indexed
  required final pulumi.Input<String> indexedItemCount,

  /// Total count of items that have been removed
  required final pulumi.Input<String> removedItemCount,

  /// Total count of items that have been skipped
  required final pulumi.Input<String> skippedItemCount,

  /// Timestamp when data source started indexing
  required final pulumi.Input<String> startedAt,

  /// Status of the indexed data source
  required final pulumi.Input<String> status,

  /// Total size of files in data source in bytes
  required final pulumi.Input<String> totalBytes,

  /// Total size of indexed files in bytes
  required final pulumi.Input<String> totalBytesIndexed,

  /// Total file count in the data source
  required final pulumi.Input<String> totalFileCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completedAt': completedAt,
      'dataSourceUuid': dataSourceUuid,
      'errorDetails': errorDetails,
      'errorMsg': errorMsg,
      'failedItemCount': failedItemCount,
      'indexedFileCount': indexedFileCount,
      'indexedItemCount': indexedItemCount,
      'removedItemCount': removedItemCount,
      'skippedItemCount': skippedItemCount,
      'startedAt': startedAt,
      'status': status,
      'totalBytes': totalBytes,
      'totalBytesIndexed': totalBytesIndexed,
      'totalFileCount': totalFileCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completedAt: pulumi.decodeInput(map['completedAt'], pulumi.decodeString),
      dataSourceUuid: pulumi.decodeInput(
        map['dataSourceUuid'],
        pulumi.decodeString,
      ),
      errorDetails: pulumi.decodeInput(
        map['errorDetails'],
        pulumi.decodeString,
      ),
      errorMsg: pulumi.decodeInput(map['errorMsg'], pulumi.decodeString),
      failedItemCount: pulumi.decodeInput(
        map['failedItemCount'],
        pulumi.decodeString,
      ),
      indexedFileCount: pulumi.decodeInput(
        map['indexedFileCount'],
        pulumi.decodeString,
      ),
      indexedItemCount: pulumi.decodeInput(
        map['indexedItemCount'],
        pulumi.decodeString,
      ),
      removedItemCount: pulumi.decodeInput(
        map['removedItemCount'],
        pulumi.decodeString,
      ),
      skippedItemCount: pulumi.decodeInput(
        map['skippedItemCount'],
        pulumi.decodeString,
      ),
      startedAt: pulumi.decodeInput(map['startedAt'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      totalBytes: pulumi.decodeInput(map['totalBytes'], pulumi.decodeString),
      totalBytesIndexed: pulumi.decodeInput(
        map['totalBytesIndexed'],
        pulumi.decodeString,
      ),
      totalFileCount: pulumi.decodeInput(
        map['totalFileCount'],
        pulumi.decodeString,
      ),
    );
  }
}
