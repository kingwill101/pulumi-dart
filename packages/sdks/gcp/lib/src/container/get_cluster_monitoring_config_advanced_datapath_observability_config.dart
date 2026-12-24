// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterMonitoringConfigAdvancedDatapathObservabilityConfig({
  /// Whether or not the advanced datapath metrics are enabled.
  required final pulumi.Input<bool> enableMetrics,

  /// Whether or not Relay is enabled.
  required final pulumi.Input<bool> enableRelay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableMetrics': enableMetrics,
      'enableRelay': enableRelay,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableMetrics: pulumi.decodeInput(
        map['enableMetrics'],
        pulumi.decodeBool,
      ),
      enableRelay: pulumi.decodeInput(map['enableRelay'], pulumi.decodeBool),
    );
  }
}
