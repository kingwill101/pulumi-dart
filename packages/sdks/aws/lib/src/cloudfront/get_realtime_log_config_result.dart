// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_realtime_log_config_endpoint.dart';

/// Result data returned by getRealtimeLogConfig.
class const GetRealtimeLogConfigResult({
  /// ARN of the CloudFront real-time log configuration.
  final String? arn,

  /// (Required) Amazon Kinesis data streams where real-time log data is sent.
  final List<GetRealtimeLogConfigEndpoint>? endpoints,

  /// (Required) Fields that are included in each real-time log record. See the [AWS documentation](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/real-time-logs.html#understand-real-time-log-config-fields) for supported values.
  final List<String>? fields,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// (Required) Sampling rate for this real-time log configuration. The sampling rate determines the percentage of viewer requests that are represented in the real-time log data. An integer between `1` and `100`, inclusive.
  final int? samplingRate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'endpoints': ?switch (endpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRealtimeLogConfigEndpoint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'fields': ?fields,
      'id': ?id,
      'name': ?name,
      'samplingRate': ?samplingRate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      endpoints: pulumi.decodeOptional(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRealtimeLogConfigEndpoint.fromMap,
        ),
      ),
      fields: pulumi.decodeOptional(
        map['fields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      samplingRate: pulumi.decodeOptional(
        map['samplingRate'],
        pulumi.decodeInt,
      ),
    );
  }
}
