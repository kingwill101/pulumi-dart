// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_replication_config_rule_destination_metrics_event_threshold.dart';

class const BucketReplicationConfigRuleDestinationMetrics({
  /// Configuration block that specifies the time threshold for emitting the `s3:Replication:OperationMissedThreshold` event. See below.
  final pulumi.Input<
    BucketReplicationConfigRuleDestinationMetricsEventThreshold?
  >?
  eventThreshold,

  /// Status of the Destination Metrics. Either `"Enabled"` or `"Disabled"`.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventThreshold':
          ?pulumi.Input.mapOptionalInputValue<
            BucketReplicationConfigRuleDestinationMetricsEventThreshold,
            Map<String, dynamic>
          >(eventThreshold, (value) => value.toMap()),
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventThreshold: pulumi.decodeOptionalObjectInput(
        map['eventThreshold'],
        BucketReplicationConfigRuleDestinationMetricsEventThreshold.fromMap,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
