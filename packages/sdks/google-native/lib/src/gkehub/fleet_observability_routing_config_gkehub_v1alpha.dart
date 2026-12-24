// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_observability_routing_config_mode_gkehub_v1alpha.dart';

/// RoutingConfig configures the behaviour of fleet logging feature.
class const FleetObservabilityRoutingConfigGkehubV1alpha({
  /// mode configures the logs routing mode.
  final pulumi.Input<FleetObservabilityRoutingConfigModeGkehubV1alpha?>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode':
          ?pulumi.Input.mapOptionalInputValue<
            FleetObservabilityRoutingConfigModeGkehubV1alpha,
            String
          >(mode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        FleetObservabilityRoutingConfigModeGkehubV1alpha.fromValue,
      ),
    );
  }
}
