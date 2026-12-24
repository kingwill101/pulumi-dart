// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains information used to connect to a Kubernetes cluster
class const KubernetesConnectionDetailsResponse({
  /// Gets the Instance type.
  /// Expected value is 'Kubernetes'.
  required final pulumi.Input<String> instanceType,

  /// Gets the kubeconfig for the cluster.
  final pulumi.Input<String?>? kubeConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceType': instanceType,
      'kubeConfig': ?kubeConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      kubeConfig: pulumi.decodeOptionalInput(
        map['kubeConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
