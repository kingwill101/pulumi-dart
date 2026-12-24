// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cloud endpoint change enumeration activity object
class const CloudEndpointChangeEnumerationActivityResponse({
  /// Progress percentage for processing deletes. This is done separately from the rest of the enumeration run
  required final pulumi.Input<int> deletesProgressPercent,

  /// Last updated timestamp
  required final pulumi.Input<String> lastUpdatedTimestamp,

  /// Estimate of time remaining for the enumeration run
  required final pulumi.Input<int> minutesRemaining,

  /// Change enumeration operation state
  required final pulumi.Input<String> operationState,

  /// Count of directories processed
  required final pulumi.Input<double> processedDirectoriesCount,

  /// Count of files processed
  required final pulumi.Input<double> processedFilesCount,

  /// Progress percentage for change enumeration run, excluding processing of deletes
  required final pulumi.Input<int> progressPercent,

  /// Timestamp when change enumeration started
  required final pulumi.Input<String> startedTimestamp,

  /// When non-zero, indicates an issue that is delaying change enumeration
  required final pulumi.Input<int> statusCode,

  /// Change enumeration total counts state
  required final pulumi.Input<String> totalCountsState,

  /// Total count of directories enumerated
  required final pulumi.Input<double> totalDirectoriesCount,

  /// Total count of files enumerated
  required final pulumi.Input<double> totalFilesCount,

  /// Total enumerated size in bytes
  required final pulumi.Input<double> totalSizeBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletesProgressPercent': deletesProgressPercent,
      'lastUpdatedTimestamp': lastUpdatedTimestamp,
      'minutesRemaining': minutesRemaining,
      'operationState': operationState,
      'processedDirectoriesCount': processedDirectoriesCount,
      'processedFilesCount': processedFilesCount,
      'progressPercent': progressPercent,
      'startedTimestamp': startedTimestamp,
      'statusCode': statusCode,
      'totalCountsState': totalCountsState,
      'totalDirectoriesCount': totalDirectoriesCount,
      'totalFilesCount': totalFilesCount,
      'totalSizeBytes': totalSizeBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletesProgressPercent: pulumi.decodeInput(
        map['deletesProgressPercent'],
        pulumi.decodeInt,
      ),
      lastUpdatedTimestamp: pulumi.decodeInput(
        map['lastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
      minutesRemaining: pulumi.decodeInput(
        map['minutesRemaining'],
        pulumi.decodeInt,
      ),
      operationState: pulumi.decodeInput(
        map['operationState'],
        pulumi.decodeString,
      ),
      processedDirectoriesCount: pulumi.decodeInput(
        map['processedDirectoriesCount'],
        pulumi.decodeNumber,
      ),
      processedFilesCount: pulumi.decodeInput(
        map['processedFilesCount'],
        pulumi.decodeNumber,
      ),
      progressPercent: pulumi.decodeInput(
        map['progressPercent'],
        pulumi.decodeInt,
      ),
      startedTimestamp: pulumi.decodeInput(
        map['startedTimestamp'],
        pulumi.decodeString,
      ),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeInt),
      totalCountsState: pulumi.decodeInput(
        map['totalCountsState'],
        pulumi.decodeString,
      ),
      totalDirectoriesCount: pulumi.decodeInput(
        map['totalDirectoriesCount'],
        pulumi.decodeNumber,
      ),
      totalFilesCount: pulumi.decodeInput(
        map['totalFilesCount'],
        pulumi.decodeNumber,
      ),
      totalSizeBytes: pulumi.decodeInput(
        map['totalSizeBytes'],
        pulumi.decodeNumber,
      ),
    );
  }
}
