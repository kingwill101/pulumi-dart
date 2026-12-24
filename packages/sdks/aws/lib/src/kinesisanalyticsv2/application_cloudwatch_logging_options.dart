// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationCloudwatchLoggingOptions({
  /// Identifier of the CloudWatch logging option.
  final pulumi.Input<String?>? cloudwatchLoggingOptionId,

  /// ARN of the CloudWatch log stream to receive application messages.
  required final pulumi.Input<String> logStreamArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLoggingOptionId': ?cloudwatchLoggingOptionId,
      'logStreamArn': logStreamArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLoggingOptionId: pulumi.decodeOptionalInput(
        map['cloudwatchLoggingOptionId'],
        pulumi.decodeString,
      ),
      logStreamArn: pulumi.decodeInput(
        map['logStreamArn'],
        pulumi.decodeString,
      ),
    );
  }
}
