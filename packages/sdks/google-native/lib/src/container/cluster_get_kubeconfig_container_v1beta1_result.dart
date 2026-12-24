// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by Cluster.getKubeconfig.
class const ClusterGetKubeconfigContainerV1beta1Result({
  required final String kubeconfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kubeconfig': kubeconfig};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(kubeconfig: pulumi.decodeString(map['kubeconfig']));
  }
}
