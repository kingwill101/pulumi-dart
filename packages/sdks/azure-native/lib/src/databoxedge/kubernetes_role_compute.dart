// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Kubernetes role compute resource
class const KubernetesRoleCompute({
  /// VM profile
  required final pulumi.Input<String> vmProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vmProfile': vmProfile};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vmProfile: pulumi.decodeInput(map['vmProfile'], pulumi.decodeString),
    );
  }
}
