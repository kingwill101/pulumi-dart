// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectConfigPlatformLogsConfig({
  /// The state of the platform logs: enabled or disabled.
  /// Possible values are: `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? loggingState,

  /// The severity level for the logs. Logs will be generated if their
  /// severity level is &gt;= than the value of the severity level mentioned here.
  /// Possible values are: `DEBUG`, `INFO`, `NOTICE`, `WARNING`, `ERROR`, `CRITICAL`, `ALERT`, `EMERGENCY`.
  final pulumi.Input<String?>? severityLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loggingState': ?loggingState,
      'severityLevel': ?severityLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loggingState: pulumi.decodeOptionalInput(
        map['loggingState'],
        pulumi.decodeString,
      ),
      severityLevel: pulumi.decodeOptionalInput(
        map['severityLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
