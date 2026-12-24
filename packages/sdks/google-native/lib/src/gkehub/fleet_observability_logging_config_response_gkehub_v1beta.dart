// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_observability_routing_config_response_gkehub_v1beta.dart';

/// LoggingConfig defines the configuration for different types of logs.
class const FleetObservabilityLoggingConfigResponseGkehubV1beta({
  /// Specified if applying the default routing config to logs not specified in other configs.
  required final pulumi.Input<
    FleetObservabilityRoutingConfigResponseGkehubV1beta
  >
  defaultConfig,

  /// Specified if applying the routing config to all logs for all fleet scopes.
  required final pulumi.Input<
    FleetObservabilityRoutingConfigResponseGkehubV1beta
  >
  fleetScopeLogsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultConfig':
          pulumi.Input.mapInputValue<
            FleetObservabilityRoutingConfigResponseGkehubV1beta,
            Map<String, dynamic>
          >(defaultConfig, (value) => value.toMap()),
      'fleetScopeLogsConfig':
          pulumi.Input.mapInputValue<
            FleetObservabilityRoutingConfigResponseGkehubV1beta,
            Map<String, dynamic>
          >(fleetScopeLogsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultConfig: pulumi.decodeObjectInput(
        map['defaultConfig'],
        FleetObservabilityRoutingConfigResponseGkehubV1beta.fromMap,
      ),
      fleetScopeLogsConfig: pulumi.decodeObjectInput(
        map['fleetScopeLogsConfig'],
        FleetObservabilityRoutingConfigResponseGkehubV1beta.fromMap,
      ),
    );
  }
}
