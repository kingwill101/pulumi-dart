// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_observability_routing_config_response_gkehub_v1alpha.dart';

/// LoggingConfig defines the configuration for different types of logs.
class const FleetObservabilityLoggingConfigResponseGkehubV1alpha({
  /// Specified if applying the default routing config to logs not specified in other configs.
  required final pulumi.Input<
    FleetObservabilityRoutingConfigResponseGkehubV1alpha
  >
  defaultConfig,

  /// Specified if applying the routing config to all logs for all fleet scopes.
  required final pulumi.Input<
    FleetObservabilityRoutingConfigResponseGkehubV1alpha
  >
  fleetScopeLogsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultConfig':
          pulumi.Input.mapInputValue<
            FleetObservabilityRoutingConfigResponseGkehubV1alpha,
            Map<String, dynamic>
          >(defaultConfig, (value) => value.toMap()),
      'fleetScopeLogsConfig':
          pulumi.Input.mapInputValue<
            FleetObservabilityRoutingConfigResponseGkehubV1alpha,
            Map<String, dynamic>
          >(fleetScopeLogsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultConfig: pulumi.decodeObjectInput(
        map['defaultConfig'],
        FleetObservabilityRoutingConfigResponseGkehubV1alpha.fromMap,
      ),
      fleetScopeLogsConfig: pulumi.decodeObjectInput(
        map['fleetScopeLogsConfig'],
        FleetObservabilityRoutingConfigResponseGkehubV1alpha.fromMap,
      ),
    );
  }
}
