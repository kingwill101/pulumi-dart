// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionRevisionServiceConfigTelemetryConfigLoggingConfig({
  /// Log level for application logs emitted by the web function.
  final pulumi.Input<String?>? applicationLogLevel,

  /// Name of the Amazon CloudWatch Logs log group the web function sends logs to.
  final pulumi.Input<String?>? logGroup,

  /// Log level for system logs emitted by the Lambda runtime.
  final pulumi.Input<String?>? systemLogLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLogLevel': ?applicationLogLevel,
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
