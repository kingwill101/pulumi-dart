// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterMonitoringConfigManagedPrometheusAutoMonitoringConfig({
  /// Whether or not to enable GKE Auto-Monitoring. Supported values include: `ALL`, `NONE`.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scope': scope};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(scope: pulumi.decodeInput(map['scope'], pulumi.decodeString));
  }
}
