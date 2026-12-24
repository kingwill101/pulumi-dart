// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The set of all usage signals that Data Catalog stores. Note: Usually, these signals are updated daily. In rare cases, an update may fail but will be performed again on the next day.
class const GoogleCloudDatacatalogV1UsageSignalResponse({
  /// Common usage statistics over each of the predefined time ranges. Supported time ranges are `{"24H", "7D", "30D", "Lifetime"}`.
  required final pulumi.Input<Map<String, String>> commonUsageWithinTimeRange,

  /// Favorite count in the source system.
  required final pulumi.Input<String> favoriteCount,

  /// The end timestamp of the duration of usage statistics.
  required final pulumi.Input<String> updateTime,

  /// BigQuery usage statistics over each of the predefined time ranges. Supported time ranges are `{"24H", "7D", "30D"}`.
  required final pulumi.Input<Map<String, String>> usageWithinTimeRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commonUsageWithinTimeRange': commonUsageWithinTimeRange,
      'favoriteCount': favoriteCount,
      'updateTime': updateTime,
      'usageWithinTimeRange': usageWithinTimeRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commonUsageWithinTimeRange: pulumi.decodeInput(
        map['commonUsageWithinTimeRange'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      favoriteCount: pulumi.decodeInput(
        map['favoriteCount'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
      usageWithinTimeRange: pulumi.decodeInput(
        map['usageWithinTimeRange'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
