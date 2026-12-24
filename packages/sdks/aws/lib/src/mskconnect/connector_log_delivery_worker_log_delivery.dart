// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_log_delivery_worker_log_delivery_cloudwatch_logs.dart';
import 'connector_log_delivery_worker_log_delivery_firehose.dart';
import 'connector_log_delivery_worker_log_delivery_s3.dart';

class const ConnectorLogDeliveryWorkerLogDelivery({
  /// Details about delivering logs to Amazon CloudWatch Logs. See `cloudwatchLogs` Block for details.
  final pulumi.Input<ConnectorLogDeliveryWorkerLogDeliveryCloudwatchLogs?>?
  cloudwatchLogs,

  /// Details about delivering logs to Amazon Kinesis Data Firehose. See `firehose` Block for details.
  final pulumi.Input<ConnectorLogDeliveryWorkerLogDeliveryFirehose?>? firehose,

  /// Details about delivering logs to Amazon S3. See `s3` Block for deetails.
  final pulumi.Input<ConnectorLogDeliveryWorkerLogDeliveryS3?>? s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogs':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorLogDeliveryWorkerLogDeliveryCloudwatchLogs,
            Map<String, dynamic>
          >(cloudwatchLogs, (value) => value.toMap()),
      'firehose':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorLogDeliveryWorkerLogDeliveryFirehose,
            Map<String, dynamic>
          >(firehose, (value) => value.toMap()),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorLogDeliveryWorkerLogDeliveryS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogs: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLogs'],
        ConnectorLogDeliveryWorkerLogDeliveryCloudwatchLogs.fromMap,
      ),
      firehose: pulumi.decodeOptionalObjectInput(
        map['firehose'],
        ConnectorLogDeliveryWorkerLogDeliveryFirehose.fromMap,
      ),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        ConnectorLogDeliveryWorkerLogDeliveryS3.fromMap,
      ),
    );
  }
}
