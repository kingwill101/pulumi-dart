// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_observability_routing_config.dart';

/// LoggingConfig defines the configuration for different types of logs.
class const FleetObservabilityLoggingConfig({
  /// Specified if applying the default routing config to logs not specified in other configs.
  final pulumi.Input<FleetObservabilityRoutingConfig?>? defaultConfig,

  /// Specified if applying the routing config to all logs for all fleet scopes.
  final pulumi.Input<FleetObservabilityRoutingConfig?>? fleetScopeLogsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FleetObservabilityRoutingConfig,
            Map<String, dynamic>
          >(defaultConfig, (value) => value.toMap()),
      'fleetScopeLogsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FleetObservabilityRoutingConfig,
            Map<String, dynamic>
          >(fleetScopeLogsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultConfig: pulumi.decodeOptionalObjectInput(
        map['defaultConfig'],
        FleetObservabilityRoutingConfig.fromMap,
      ),
      fleetScopeLogsConfig: pulumi.decodeOptionalObjectInput(
        map['fleetScopeLogsConfig'],
        FleetObservabilityRoutingConfig.fromMap,
      ),
    );
  }
}
