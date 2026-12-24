// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PolicyControllerMonitoring specifies the backends Policy Controller should export metrics to. For example, to specify metrics should be exported to Cloud Monitoring and Prometheus, specify backends: ["cloudmonitoring", "prometheus"]
class const ConfigManagementPolicyControllerMonitoringResponseGkehubV1alpha({
  /// Specifies the list of backends Policy Controller will export to. An empty list would effectively disable metrics export.
  required final pulumi.Input<List<String>> backends,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'backends': backends};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backends: pulumi.decodeInput(
        map['backends'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
