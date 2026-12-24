// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for the Kubernetes Dashboard.
class const KubernetesDashboardResponseContainerV1beta1({
  /// Whether the Kubernetes Dashboard is enabled for this cluster.
  required final pulumi.Input<bool> disabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disabled': disabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
    );
  }
}
