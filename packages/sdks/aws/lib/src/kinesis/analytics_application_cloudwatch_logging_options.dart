// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalyticsApplicationCloudwatchLoggingOptions({
  /// ARN of the Kinesis Analytics Application.
  final pulumi.Input<String?>? id,

  /// ARN of the CloudWatch Log Stream.
  required final pulumi.Input<String> logStreamArn,

  /// ARN of the IAM Role used to send application messages.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'logStreamArn': logStreamArn,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      logStreamArn: pulumi.decodeInput(
        map['logStreamArn'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
