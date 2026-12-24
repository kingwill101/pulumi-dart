// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'destinations_configuration.dart';
import 'logs_configuration.dart';
import 'metrics_configuration.dart';
import 'traces_configuration.dart';

/// Configuration of Open Telemetry
class const OpenTelemetryConfiguration({
  /// Open telemetry destinations configuration
  final pulumi.Input<DestinationsConfiguration?>? destinationsConfiguration,

  /// Open telemetry logs configuration
  final pulumi.Input<LogsConfiguration?>? logsConfiguration,

  /// Open telemetry metrics configuration
  final pulumi.Input<MetricsConfiguration?>? metricsConfiguration,

  /// Open telemetry trace configuration
  final pulumi.Input<TracesConfiguration?>? tracesConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DestinationsConfiguration,
            Map<String, dynamic>
          >(destinationsConfiguration, (value) => value.toMap()),
      'logsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LogsConfiguration,
            Map<String, dynamic>
          >(logsConfiguration, (value) => value.toMap()),
      'metricsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MetricsConfiguration,
            Map<String, dynamic>
          >(metricsConfiguration, (value) => value.toMap()),
      'tracesConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TracesConfiguration,
            Map<String, dynamic>
          >(tracesConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationsConfiguration: pulumi.decodeOptionalObjectInput(
        map['destinationsConfiguration'],
        DestinationsConfiguration.fromMap,
      ),
      logsConfiguration: pulumi.decodeOptionalObjectInput(
        map['logsConfiguration'],
        LogsConfiguration.fromMap,
      ),
      metricsConfiguration: pulumi.decodeOptionalObjectInput(
        map['metricsConfiguration'],
        MetricsConfiguration.fromMap,
      ),
      tracesConfiguration: pulumi.decodeOptionalObjectInput(
        map['tracesConfiguration'],
        TracesConfiguration.fromMap,
      ),
    );
  }
}
