// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationApplicationConfigurationFlinkApplicationConfigurationMonitoringConfiguration({
  /// Whether to use the default CloudWatch logging configuration for an application. Valid values: `CUSTOM`, `DEFAULT`. Set this attribute to `CUSTOM` in order for any specified `logLevel` or `metricsLevel` attribute values to be effective.
  required final pulumi.Input<String> configurationType,

  /// Verbosity of the CloudWatch Logs for an application. Valid values: `DEBUG`, `ERROR`, `INFO`, `WARN`.
  final pulumi.Input<String?>? logLevel,

  /// Granularity of the CloudWatch Logs for an application. Valid values: `APPLICATION`, `OPERATOR`, `PARALLELISM`, `TASK`.
  final pulumi.Input<String?>? metricsLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationType': configurationType,
      'logLevel': ?logLevel,
      'metricsLevel': ?metricsLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationType: pulumi.decodeInput(
        map['configurationType'],
        pulumi.decodeString,
      ),
      logLevel: pulumi.decodeOptionalInput(
        map['logLevel'],
        pulumi.decodeString,
      ),
      metricsLevel: pulumi.decodeOptionalInput(
        map['metricsLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
