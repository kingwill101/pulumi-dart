// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'realtime_log_config_endpoint.dart';

/// {@template pulumi_cloudfront_realtime_log_config_realtime_log_config_args_doc}
/// The set of arguments for RealtimeLogConfig.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_realtime_log_config_realtime_log_config_args_doc}
class const RealtimeLogConfigArgs({
  /// The Amazon Kinesis data streams where real-time log data is sent.
  required final pulumi.Input<RealtimeLogConfigEndpoint> endpoint,

  /// The fields that are included in each real-time log record. See the [AWS documentation](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/real-time-logs.html#understand-real-time-log-config-fields) for supported values. This includes `viewer-request-log-data` and `viewer-response-log-data`, which carry the custom data that a CloudFront Function logs with `cf.logCustomData()`.
  required final pulumi.Input<List<String>> fields,

  /// The unique name to identify this real-time log configuration.
  final pulumi.Input<String?>? name,

  /// The sampling rate for this real-time log configuration. The sampling rate determines the percentage of viewer requests that are represented in the real-time log data. An integer between `1` and `100`, inclusive.
  required final pulumi.Input<int> samplingRate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint':
          pulumi.Input.mapInputValue<
            RealtimeLogConfigEndpoint,
            Map<String, dynamic>
          >(endpoint, (value) => value.toMap()),
      'fields': fields,
      'name': ?name,
      'samplingRate': samplingRate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeObjectInput(
        map['endpoint'],
        RealtimeLogConfigEndpoint.fromMap,
      ),
      fields: pulumi.decodeInput(
        map['fields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      samplingRate: pulumi.decodeInput(map['samplingRate'], pulumi.decodeInt),
    );
  }
}
