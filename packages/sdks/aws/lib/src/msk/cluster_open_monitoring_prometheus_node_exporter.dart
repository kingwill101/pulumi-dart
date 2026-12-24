// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterOpenMonitoringPrometheusNodeExporter({
  /// Whether to enable or disable the Node Exporter.
  required final pulumi.Input<bool> enabledInBroker,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabledInBroker': enabledInBroker};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledInBroker: pulumi.decodeInput(
        map['enabledInBroker'],
        pulumi.decodeBool,
      ),
    );
  }
}
