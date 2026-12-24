// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'destinations_configuration_response.dart';
import 'logs_configuration_response.dart';
import 'metrics_configuration_response.dart';
import 'traces_configuration_response.dart';

/// Configuration of Open Telemetry
class const OpenTelemetryConfigurationResponse({
  /// Open telemetry destinations configuration
  final pulumi.Input<DestinationsConfigurationResponse?>?
  destinationsConfiguration,

  /// Open telemetry logs configuration
  final pulumi.Input<LogsConfigurationResponse?>? logsConfiguration,

  /// Open telemetry metrics configuration
  final pulumi.Input<MetricsConfigurationResponse?>? metricsConfiguration,

  /// Open telemetry trace configuration
  final pulumi.Input<TracesConfigurationResponse?>? tracesConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DestinationsConfigurationResponse,
            Map<String, dynamic>
          >(destinationsConfiguration, (value) => value.toMap()),
      'logsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LogsConfigurationResponse,
            Map<String, dynamic>
          >(logsConfiguration, (value) => value.toMap()),
      'metricsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MetricsConfigurationResponse,
            Map<String, dynamic>
          >(metricsConfiguration, (value) => value.toMap()),
      'tracesConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TracesConfigurationResponse,
            Map<String, dynamic>
          >(tracesConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationsConfiguration: pulumi.decodeOptionalObjectInput(
        map['destinationsConfiguration'],
        DestinationsConfigurationResponse.fromMap,
      ),
      logsConfiguration: pulumi.decodeOptionalObjectInput(
        map['logsConfiguration'],
        LogsConfigurationResponse.fromMap,
      ),
      metricsConfiguration: pulumi.decodeOptionalObjectInput(
        map['metricsConfiguration'],
        MetricsConfigurationResponse.fromMap,
      ),
      tracesConfiguration: pulumi.decodeOptionalObjectInput(
        map['tracesConfiguration'],
        TracesConfigurationResponse.fromMap,
      ),
    );
  }
}
