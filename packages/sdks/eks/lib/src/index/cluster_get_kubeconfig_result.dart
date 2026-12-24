import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by Cluster.getKubeconfig.
class const ClusterGetKubeconfigResult({
  /// The kubeconfig for the cluster.
  required final String result,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'result': result};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(result: pulumi.decodeString(map['result']));
  }
}
