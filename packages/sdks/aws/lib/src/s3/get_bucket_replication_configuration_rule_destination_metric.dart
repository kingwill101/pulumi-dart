// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bucket_replication_configuration_rule_destination_metric_event_threshold.dart';

class const GetBucketReplicationConfigurationRuleDestinationMetric({
  /// Configuration block that specifies the time threshold for emitting the `s3:Replication:OperationMissedThreshold` event. See `eventThreshold` Block below.
  required final pulumi.Input<
    List<GetBucketReplicationConfigurationRuleDestinationMetricEventThreshold>
  >
  eventThresholds,

  /// Whether Amazon S3 replicates objects created with server-side encryption using an AWS KMS key stored in KMS.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventThresholds':
          pulumi.Input.mapInputValue<
            List<
              GetBucketReplicationConfigurationRuleDestinationMetricEventThreshold
            >,
            List<Map<String, dynamic>>
          >(
            eventThresholds,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketReplicationConfigurationRuleDestinationMetricEventThreshold,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventThresholds: pulumi.decodeInput(
        map['eventThresholds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketReplicationConfigurationRuleDestinationMetricEventThreshold
              .fromMap,
        ),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
