// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Server endpoint cloud tiering status object.
class const CloudTieringCachePerformanceResponse({
  /// Count of bytes that were served from the local server
  required final pulumi.Input<double> cacheHitBytes,

  /// Percentage of total bytes (hit + miss) that were served from the local server
  required final pulumi.Input<int> cacheHitBytesPercent,

  /// Count of bytes that were served from the cloud
  required final pulumi.Input<double> cacheMissBytes,

  /// Last updated timestamp
  required final pulumi.Input<String> lastUpdatedTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheHitBytes': cacheHitBytes,
      'cacheHitBytesPercent': cacheHitBytesPercent,
      'cacheMissBytes': cacheMissBytes,
      'lastUpdatedTimestamp': lastUpdatedTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheHitBytes: pulumi.decodeInput(
        map['cacheHitBytes'],
        pulumi.decodeNumber,
      ),
      cacheHitBytesPercent: pulumi.decodeInput(
        map['cacheHitBytesPercent'],
        pulumi.decodeInt,
      ),
      cacheMissBytes: pulumi.decodeInput(
        map['cacheMissBytes'],
        pulumi.decodeNumber,
      ),
      lastUpdatedTimestamp: pulumi.decodeInput(
        map['lastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
