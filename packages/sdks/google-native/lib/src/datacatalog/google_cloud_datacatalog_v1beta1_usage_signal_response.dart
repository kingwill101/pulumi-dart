// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The set of all usage signals that we store in Data Catalog.
class const GoogleCloudDatacatalogV1beta1UsageSignalResponse({
  /// The timestamp of the end of the usage statistics duration.
  required final pulumi.Input<String> updateTime,

  /// Usage statistics over each of the pre-defined time ranges, supported strings for time ranges are {"24H", "7D", "30D"}.
  required final pulumi.Input<Map<String, String>> usageWithinTimeRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'updateTime': updateTime,
      'usageWithinTimeRange': usageWithinTimeRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
      usageWithinTimeRange: pulumi.decodeInput(
        map['usageWithinTimeRange'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
