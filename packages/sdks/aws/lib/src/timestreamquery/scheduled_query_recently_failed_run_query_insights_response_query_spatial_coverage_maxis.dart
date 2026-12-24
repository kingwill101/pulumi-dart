// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduledQueryRecentlyFailedRunQueryInsightsResponseQuerySpatialCoverageMaxis({
  /// Partition key used for partitioning, which can be a default measureName or a customer defined partition key.
  final pulumi.Input<List<String>?>? partitionKeys,

  /// ARN of the table which is queried with the largest time range.
  final pulumi.Input<String?>? tableArn,

  /// Maximum duration in nanoseconds between the start and end of the query.
  final pulumi.Input<double?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'partitionKeys': ?partitionKeys,
      'tableArn': ?tableArn,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partitionKeys: pulumi.decodeOptionalInput(
        map['partitionKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tableArn: pulumi.decodeOptionalInput(
        map['tableArn'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeNumber),
    );
  }
}
