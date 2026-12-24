// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'advanced_datapath_observability_config_relay_mode.dart';

/// AdvancedDatapathObservabilityConfig specifies configuration of observability features of advanced datapath.
class const AdvancedDatapathObservabilityConfig({
  /// Expose flow metrics on nodes
  final pulumi.Input<bool?>? enableMetrics,

  /// Method used to make Relay available
  final pulumi.Input<AdvancedDatapathObservabilityConfigRelayMode?>? relayMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableMetrics': ?enableMetrics,
      'relayMode':
          ?pulumi.Input.mapOptionalInputValue<
            AdvancedDatapathObservabilityConfigRelayMode,
            String
          >(relayMode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableMetrics: pulumi.decodeOptionalInput(
        map['enableMetrics'],
        pulumi.decodeBool,
      ),
      relayMode: pulumi.decodeEnumOptionalInput(
        map['relayMode'],
        AdvancedDatapathObservabilityConfigRelayMode.fromValue,
      ),
    );
  }
}
