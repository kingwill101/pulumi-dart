// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_observability_logging_config.dart';

/// **Fleet Observability**: The Hub-wide input for the FleetObservability feature.
class const FleetObservabilityFeatureSpec({
  /// Specified if fleet logging feature is enabled for the entire fleet. If UNSPECIFIED, fleet logging feature is disabled for the entire fleet.
  final pulumi.Input<FleetObservabilityLoggingConfig?>? loggingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FleetObservabilityLoggingConfig,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loggingConfig: pulumi.decodeOptionalObjectInput(
        map['loggingConfig'],
        FleetObservabilityLoggingConfig.fromMap,
      ),
    );
  }
}
