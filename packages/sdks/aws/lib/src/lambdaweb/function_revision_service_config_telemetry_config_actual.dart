// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_revision_service_config_telemetry_config_actual_logging_config.dart';

class const FunctionRevisionServiceConfigTelemetryConfigActual({
  /// Deployed logging configuration.
  required final pulumi.Input<
    List<FunctionRevisionServiceConfigTelemetryConfigActualLoggingConfig>
  >
  loggingConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loggingConfigs':
          pulumi.Input.mapInputValue<
            List<
              FunctionRevisionServiceConfigTelemetryConfigActualLoggingConfig
            >,
            List<Map<String, dynamic>>
          >(
            loggingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  FunctionRevisionServiceConfigTelemetryConfigActualLoggingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loggingConfigs: pulumi.decodeInput(
        map['loggingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          FunctionRevisionServiceConfigTelemetryConfigActualLoggingConfig
              .fromMap,
        ),
      ),
    );
  }
}
