// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_revision_service_config_telemetry_config_logging_config.dart';

class const FunctionRevisionServiceConfigTelemetryConfig({
  /// Deployed logging configuration.
  final pulumi.Input<
    FunctionRevisionServiceConfigTelemetryConfigLoggingConfig?
  >?
  loggingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionRevisionServiceConfigTelemetryConfigLoggingConfig,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loggingConfig: pulumi.decodeOptionalObjectInput(
        map['loggingConfig'],
        FunctionRevisionServiceConfigTelemetryConfigLoggingConfig.fromMap,
      ),
    );
  }
}
