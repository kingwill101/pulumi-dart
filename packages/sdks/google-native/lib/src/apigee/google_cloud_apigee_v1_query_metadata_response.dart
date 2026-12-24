// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoogleCloudApigeeV1QueryMetadataResponse({
  /// Dimensions of the AsyncQuery.
  required final pulumi.Input<List<String>> dimensions,

  /// End timestamp of the query range.
  required final pulumi.Input<String> endTimestamp,

  /// Metrics of the AsyncQuery. Example: ["name:message_count,func:sum,alias:sum_message_count"]
  required final pulumi.Input<List<String>> metrics,

  /// Output format.
  required final pulumi.Input<String> outputFormat,

  /// Start timestamp of the query range.
  required final pulumi.Input<String> startTimestamp,

  /// Query GroupBy time unit.
  required final pulumi.Input<String> timeUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions': dimensions,
      'endTimestamp': endTimestamp,
      'metrics': metrics,
      'outputFormat': outputFormat,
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
      outputFormat: pulumi.decodeInput(
        map['outputFormat'],
        pulumi.decodeString,
      ),
      startTimestamp: pulumi.decodeInput(
        map['startTimestamp'],
        pulumi.decodeString,
      ),
      timeUnit: pulumi.decodeInput(map['timeUnit'], pulumi.decodeString),
    );
  }
}
