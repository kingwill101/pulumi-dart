// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_observability_routing_config_mode.dart';

/// RoutingConfig configures the behaviour of fleet logging feature.
class const FleetObservabilityRoutingConfig({
  /// mode configures the logs routing mode.
  final pulumi.Input<FleetObservabilityRoutingConfigMode?>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode':
          ?pulumi.Input.mapOptionalInputValue<
            FleetObservabilityRoutingConfigMode,
            String
          >(mode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        FleetObservabilityRoutingConfigMode.fromValue,
      ),
    );
  }
}
