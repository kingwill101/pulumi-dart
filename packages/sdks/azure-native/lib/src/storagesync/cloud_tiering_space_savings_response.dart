// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Server endpoint cloud tiering status object.
class const CloudTieringSpaceSavingsResponse({
  /// Cached content size on the server
  required final pulumi.Input<double> cachedSizeBytes,

  /// Last updated timestamp
  required final pulumi.Input<String> lastUpdatedTimestamp,

  /// Count of bytes saved on the server
  required final pulumi.Input<double> spaceSavingsBytes,

  /// Percentage of cached size over total size
  required final pulumi.Input<int> spaceSavingsPercent,

  /// Total size of content in the azure file share
  required final pulumi.Input<double> totalSizeCloudBytes,

  /// Volume size
  required final pulumi.Input<double> volumeSizeBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cachedSizeBytes': cachedSizeBytes,
      'lastUpdatedTimestamp': lastUpdatedTimestamp,
      'spaceSavingsBytes': spaceSavingsBytes,
      'spaceSavingsPercent': spaceSavingsPercent,
      'totalSizeCloudBytes': totalSizeCloudBytes,
      'volumeSizeBytes': volumeSizeBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cachedSizeBytes: pulumi.decodeInput(
        map['cachedSizeBytes'],
        pulumi.decodeNumber,
      ),
      lastUpdatedTimestamp: pulumi.decodeInput(
        map['lastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
      spaceSavingsBytes: pulumi.decodeInput(
        map['spaceSavingsBytes'],
        pulumi.decodeNumber,
      ),
      spaceSavingsPercent: pulumi.decodeInput(
        map['spaceSavingsPercent'],
        pulumi.decodeInt,
      ),
      totalSizeCloudBytes: pulumi.decodeInput(
        map['totalSizeCloudBytes'],
        pulumi.decodeNumber,
      ),
      volumeSizeBytes: pulumi.decodeInput(
        map['volumeSizeBytes'],
        pulumi.decodeNumber,
      ),
    );
  }
}
