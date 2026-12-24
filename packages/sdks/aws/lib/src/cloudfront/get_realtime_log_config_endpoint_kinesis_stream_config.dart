// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRealtimeLogConfigEndpointKinesisStreamConfig({
  /// (Required) ARN of an IAM role that CloudFront can use to send real-time log data to the Kinesis data stream.
  /// See the [AWS documentation](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/real-time-logs.html#understand-real-time-log-config-iam-role) for more information.
  required final pulumi.Input<String> roleArn,

  /// (Required) ARN of the Kinesis data stream.
  required final pulumi.Input<String> streamArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'roleArn': roleArn, 'streamArn': streamArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      streamArn: pulumi.decodeInput(map['streamArn'], pulumi.decodeString),
    );
  }
}
