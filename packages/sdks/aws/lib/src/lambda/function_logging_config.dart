// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionLoggingConfig({
  /// Detail level of application logs. Valid values: `TRACE`, `DEBUG`, `INFO`, `WARN`, `ERROR`, `FATAL`.
  final pulumi.Input<String?>? applicationLogLevel,

  /// Log format. Valid values: `Text`, `JSON`.
  required final pulumi.Input<String> logFormat,

  /// CloudWatch log group where logs are sent.
  final pulumi.Input<String?>? logGroup,

  /// Detail level of Lambda platform logs. Valid values: `DEBUG`, `INFO`, `WARN`.
  final pulumi.Input<String?>? systemLogLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLogLevel': ?applicationLogLevel,
      'logFormat': logFormat,
      'logGroup': ?logGroup,
      'systemLogLevel': ?systemLogLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationLogLevel: pulumi.decodeOptionalInput(
        map['applicationLogLevel'],
        pulumi.decodeString,
      ),
      logFormat: pulumi.decodeInput(map['logFormat'], pulumi.decodeString),
      logGroup: pulumi.decodeOptionalInput(
        map['logGroup'],
        pulumi.decodeString,
      ),
      systemLogLevel: pulumi.decodeOptionalInput(
        map['systemLogLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
