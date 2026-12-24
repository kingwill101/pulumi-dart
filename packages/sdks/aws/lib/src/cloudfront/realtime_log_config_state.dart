// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'realtime_log_config_endpoint.dart';

/// Input properties used for looking up and filtering RealtimeLogConfig resources.
class const RealtimeLogConfigState({
  /// ARN of the CloudFront real-time log configuration.
  final pulumi.Input<String?>? arn,

  /// The Amazon Kinesis data streams where real-time log data is sent.
  final pulumi.Input<RealtimeLogConfigEndpoint?>? endpoint,

  /// The fields that are included in each real-time log record. See the [AWS documentation](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/real-time-logs.html#understand-real-time-log-config-fields) for supported values. This includes `viewer-request-log-data` and `viewer-response-log-data`, which carry the custom data that a CloudFront Function logs with `cf.logCustomData()`.
  final pulumi.Input<List<String>?>? fields,

  /// The unique name to identify this real-time log configuration.
  final pulumi.Input<String?>? name,

  /// The sampling rate for this real-time log configuration. The sampling rate determines the percentage of viewer requests that are represented in the real-time log data. An integer between `1` and `100`, inclusive.
  final pulumi.Input<int?>? samplingRate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'endpoint':
          ?pulumi.Input.mapOptionalInputValue<
            RealtimeLogConfigEndpoint,
            Map<String, dynamic>
          >(endpoint, (value) => value.toMap()),
      'fields': ?fields,
      'name': ?name,
      'samplingRate': ?samplingRate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      endpoint: pulumi.decodeOptionalObjectInput(
        map['endpoint'],
        RealtimeLogConfigEndpoint.fromMap,
      ),
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      samplingRate: pulumi.decodeOptionalInput(
        map['samplingRate'],
        pulumi.decodeInt,
      ),
    );
  }
}
