import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getKubeconfig.
class const GetKubeconfigResult({
  /// The kubeconfig for the cluster.
  final String? result,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'result': ?result};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      result: pulumi.decodeOptional(map['result'], pulumi.decodeString),
    );
  }
}
