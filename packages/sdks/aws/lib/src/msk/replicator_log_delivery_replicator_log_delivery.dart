// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replicator_log_delivery_replicator_log_delivery_cloudwatch_logs.dart';
import 'replicator_log_delivery_replicator_log_delivery_firehose.dart';
import 'replicator_log_delivery_replicator_log_delivery_s3.dart';

class const ReplicatorLogDeliveryReplicatorLogDelivery({
  /// Configuration block for replicator log delivery to Amazon CloudWatch Logs. See `cloudwatchLogs` Block below.
  final pulumi.Input<ReplicatorLogDeliveryReplicatorLogDeliveryCloudwatchLogs?>?
  cloudwatchLogs,

  /// Configuration block for replicator log delivery to Amazon Data Firehose. See `firehose` Block below.
  final pulumi.Input<ReplicatorLogDeliveryReplicatorLogDeliveryFirehose?>?
  firehose,

  /// Configuration block for replicator log delivery to Amazon S3. See `s3` Block below.
  final pulumi.Input<ReplicatorLogDeliveryReplicatorLogDeliveryS3?>? s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogs':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicatorLogDeliveryReplicatorLogDeliveryCloudwatchLogs,
            Map<String, dynamic>
          >(cloudwatchLogs, (value) => value.toMap()),
      'firehose':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicatorLogDeliveryReplicatorLogDeliveryFirehose,
            Map<String, dynamic>
          >(firehose, (value) => value.toMap()),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicatorLogDeliveryReplicatorLogDeliveryS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogs: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLogs'],
        ReplicatorLogDeliveryReplicatorLogDeliveryCloudwatchLogs.fromMap,
      ),
      firehose: pulumi.decodeOptionalObjectInput(
        map['firehose'],
        ReplicatorLogDeliveryReplicatorLogDeliveryFirehose.fromMap,
      ),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        ReplicatorLogDeliveryReplicatorLogDeliveryS3.fromMap,
      ),
    );
  }
}
