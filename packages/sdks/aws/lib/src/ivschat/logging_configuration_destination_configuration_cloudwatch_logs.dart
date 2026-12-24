// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoggingConfigurationDestinationConfigurationCloudwatchLogs({
  /// Name of the Amazon CloudWatch Logs destination where chat activity will be logged.
  required final pulumi.Input<String> logGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logGroupName': logGroupName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroupName: pulumi.decodeInput(
        map['logGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
