// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterMonitoringConfigManagedPrometheusAutoMonitoringConfig({
  /// The scope of auto-monitoring.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scope': scope};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(scope: pulumi.decodeInput(map['scope'], pulumi.decodeString));
  }
}
