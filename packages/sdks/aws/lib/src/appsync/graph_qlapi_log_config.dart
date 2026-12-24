// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GraphQLApiLogConfig({
  /// ARN of the service role that AWS AppSync will assume to publish to Amazon CloudWatch logs in your account.
  required final pulumi.Input<String> cloudwatchLogsRoleArn,

  /// Set to TRUE to exclude sections that contain information such as headers, context, and evaluated mapping templates, regardless of logging  level. Valid values: `true`, `false`. Default value: `false`
  final pulumi.Input<bool?>? excludeVerboseContent,

  /// Field logging level. Valid values: `ALL`, `ERROR`, `NONE`.
  required final pulumi.Input<String> fieldLogLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogsRoleArn': cloudwatchLogsRoleArn,
      'excludeVerboseContent': ?excludeVerboseContent,
      'fieldLogLevel': fieldLogLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogsRoleArn: pulumi.decodeInput(
        map['cloudwatchLogsRoleArn'],
        pulumi.decodeString,
      ),
      excludeVerboseContent: pulumi.decodeOptionalInput(
        map['excludeVerboseContent'],
        pulumi.decodeBool,
      ),
      fieldLogLevel: pulumi.decodeInput(
        map['fieldLogLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
