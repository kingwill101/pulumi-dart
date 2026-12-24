// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of LoggingConfig
class const LoggingConfig({
  /// Set this property to filter the application logs for your function that Lambda sends to CloudWatch. Lambda only sends application logs at the selected level of detail and lower, where ``TRACE`` is the highest level and ``FATAL`` is the lowest.
  final pulumi.Input<dynamic>? applicationLogLevel,

  /// Property failureFeedbackRoleArn
  final pulumi.Input<String?>? failureFeedbackRoleArn,

  /// The format in which Lambda sends your function's application and system logs to CloudWatch. Select between plain text and structured JSON.
  final pulumi.Input<dynamic>? logFormat,

  /// The name of the Amazon CloudWatch log group the function sends logs to. By default, Lambda functions send logs to a default log group named ``/aws/lambda/&lt;function name&gt;``. To use a different log group, enter an existing log group or enter a new log group name.
  final pulumi.Input<String?>? logGroup,

  /// Property protocol
  final pulumi.Input<dynamic>? protocol,

  /// Property successFeedbackRoleArn
  final pulumi.Input<String?>? successFeedbackRoleArn,

  /// Property successFeedbackSampleRate
  final pulumi.Input<String?>? successFeedbackSampleRate,

  /// Set this property to filter the system logs for your function that Lambda sends to CloudWatch. Lambda only sends system logs at the selected level of detail and lower, where ``DEBUG`` is the highest level and ``WARN`` is the lowest.
  final pulumi.Input<dynamic>? systemLogLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLogLevel': ?applicationLogLevel,
      'failureFeedbackRoleArn': ?failureFeedbackRoleArn,
      'logFormat': ?logFormat,
      'logGroup': ?logGroup,
      'protocol': ?protocol,
      'successFeedbackRoleArn': ?successFeedbackRoleArn,
      'successFeedbackSampleRate': ?successFeedbackSampleRate,
      'systemLogLevel': ?systemLogLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationLogLevel: pulumi.decodeOptionalInput(
        map['applicationLogLevel'],
        (value) => value,
      ),
      failureFeedbackRoleArn: pulumi.decodeOptionalInput(
        map['failureFeedbackRoleArn'],
        pulumi.decodeString,
      ),
      logFormat: pulumi.decodeOptionalInput(map['logFormat'], (value) => value),
      logGroup: pulumi.decodeOptionalInput(
        map['logGroup'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
      successFeedbackRoleArn: pulumi.decodeOptionalInput(
        map['successFeedbackRoleArn'],
        pulumi.decodeString,
      ),
      successFeedbackSampleRate: pulumi.decodeOptionalInput(
        map['successFeedbackSampleRate'],
        pulumi.decodeString,
      ),
      systemLogLevel: pulumi.decodeOptionalInput(
        map['systemLogLevel'],
        (value) => value,
      ),
    );
  }
}
