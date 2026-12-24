// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AdvancedDatapathObservabilityConfig specifies configuration of observability features of advanced datapath.
class const AdvancedDatapathObservabilityConfigResponseContainerV1beta1({
  /// Expose flow metrics on nodes
  required final pulumi.Input<bool> enableMetrics,

  /// Method used to make Relay available
  required final pulumi.Input<String> relayMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableMetrics': enableMetrics,
      'relayMode': relayMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableMetrics: pulumi.decodeInput(
        map['enableMetrics'],
        pulumi.decodeBool,
      ),
      relayMode: pulumi.decodeInput(map['relayMode'], pulumi.decodeString),
    );
  }
}
