// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFunctionLoggingConfig({
  /// Detail level of the logs your application sends to CloudWatch when using supported logging libraries.
  required final pulumi.Input<String> applicationLogLevel,

  /// Format for your function's logs. Valid values: `Text`, `JSON`.
  required final pulumi.Input<String> logFormat,

  /// CloudWatch log group your function sends logs to.
  required final pulumi.Input<String> logGroup,

  /// Detail level of the Lambda platform event logs sent to CloudWatch.
  required final pulumi.Input<String> systemLogLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLogLevel': applicationLogLevel,
      'logFormat': logFormat,
      'logGroup': logGroup,
      'systemLogLevel': systemLogLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationLogLevel: pulumi.decodeInput(
        map['applicationLogLevel'],
        pulumi.decodeString,
      ),
      logFormat: pulumi.decodeInput(map['logFormat'], pulumi.decodeString),
      logGroup: pulumi.decodeInput(map['logGroup'], pulumi.decodeString),
      systemLogLevel: pulumi.decodeInput(
        map['systemLogLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
