// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogDeliveryConfigurationLogConfigurationCloudWatchLogsConfiguration({
  /// The ARN of the CloudWatch Logs log group to which the logs should be delivered.
  final pulumi.Input<String?>? logGroupArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logGroupArn': ?logGroupArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroupArn: pulumi.decodeOptionalInput(
        map['logGroupArn'],
        pulumi.decodeString,
      ),
    );
  }
}
