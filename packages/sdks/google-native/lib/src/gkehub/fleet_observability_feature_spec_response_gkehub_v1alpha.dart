// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_observability_logging_config_response_gkehub_v1alpha.dart';

/// **Fleet Observability**: The Hub-wide input for the FleetObservability feature.
class const FleetObservabilityFeatureSpecResponseGkehubV1alpha({
  /// Specified if fleet logging feature is enabled for the entire fleet. If UNSPECIFIED, fleet logging feature is disabled for the entire fleet.
  required final pulumi.Input<
    FleetObservabilityLoggingConfigResponseGkehubV1alpha
  >
  loggingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loggingConfig':
          pulumi.Input.mapInputValue<
            FleetObservabilityLoggingConfigResponseGkehubV1alpha,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loggingConfig: pulumi.decodeObjectInput(
        map['loggingConfig'],
        FleetObservabilityLoggingConfigResponseGkehubV1alpha.fromMap,
      ),
    );
  }
}
