// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata for the security report.
class const GoogleCloudApigeeV1SecurityReportMetadataResponse({
  /// Dimensions of the SecurityReport.
  required final pulumi.Input<List<String>> dimensions,

  /// End timestamp of the query range.
  required final pulumi.Input<String> endTimestamp,

  /// Metrics of the SecurityReport. Example: ["name:bot_count,func:sum,alias:sum_bot_count"]
  required final pulumi.Input<List<String>> metrics,

  /// MIME type / Output format.
  required final pulumi.Input<String> mimeType,

  /// Start timestamp of the query range.
  required final pulumi.Input<String> startTimestamp,

  /// Query GroupBy time unit. Example: "seconds", "minute", "hour"
  required final pulumi.Input<String> timeUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions': dimensions,
      'endTimestamp': endTimestamp,
      'metrics': metrics,
      'mimeType': mimeType,
      'startTimestamp': startTimestamp,
      'timeUnit': timeUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      endTimestamp: pulumi.decodeInput(
        map['endTimestamp'],
        pulumi.decodeString,
      ),
      metrics: pulumi.decodeInput(
        map['metrics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mimeType: pulumi.decodeInput(map['mimeType'], pulumi.decodeString),
      startTimestamp: pulumi.decodeInput(
        map['startTimestamp'],
        pulumi.decodeString,
      ),
      timeUnit: pulumi.decodeInput(map['timeUnit'], pulumi.decodeString),
    );
  }
}
