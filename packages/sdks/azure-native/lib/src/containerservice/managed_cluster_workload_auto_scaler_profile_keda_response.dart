// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// KEDA (Kubernetes Event-driven Autoscaling) settings for the workload auto-scaler profile.
class const ManagedClusterWorkloadAutoScalerProfileKedaResponse({
  /// Whether to enable KEDA.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool));
  }
}
