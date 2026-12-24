// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_observability_logging_config_gkehub_v1alpha.dart';

/// **Fleet Observability**: The Hub-wide input for the FleetObservability feature.
class const FleetObservabilityFeatureSpecGkehubV1alpha({
  /// Specified if fleet logging feature is enabled for the entire fleet. If UNSPECIFIED, fleet logging feature is disabled for the entire fleet.
  final pulumi.Input<FleetObservabilityLoggingConfigGkehubV1alpha?>?
  loggingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FleetObservabilityLoggingConfigGkehubV1alpha,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loggingConfig: pulumi.decodeOptionalObjectInput(
        map['loggingConfig'],
        FleetObservabilityLoggingConfigGkehubV1alpha.fromMap,
      ),
    );
  }
}
