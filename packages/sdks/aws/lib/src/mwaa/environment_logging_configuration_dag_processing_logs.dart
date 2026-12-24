// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnvironmentLoggingConfigurationDagProcessingLogs({
  /// ARN of the CloudWatch Logs log group where the logs are published.
  final pulumi.Input<String?>? cloudWatchLogGroupArn,

  /// Whether to enable the collection of logs.
  final pulumi.Input<bool?>? enabled,

  /// Logging level. Valid values: `CRITICAL`, `ERROR`, `WARNING`, `INFO`, `DEBUG`. Will be `INFO` by default.
  final pulumi.Input<String?>? logLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudWatchLogGroupArn': ?cloudWatchLogGroupArn,
      'enabled': ?enabled,
      'logLevel': ?logLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudWatchLogGroupArn: pulumi.decodeOptionalInput(
        map['cloudWatchLogGroupArn'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      logLevel: pulumi.decodeOptionalInput(
        map['logLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
