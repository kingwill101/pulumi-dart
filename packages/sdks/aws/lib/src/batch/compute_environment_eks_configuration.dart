// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ComputeEnvironmentEksConfiguration({
  /// ARN of the Amazon EKS cluster.
  required final pulumi.Input<String> eksClusterArn,

  /// Namespace of the Amazon EKS cluster. AWS Batch manages pods in this namespace.
  required final pulumi.Input<String> kubernetesNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eksClusterArn': eksClusterArn,
      'kubernetesNamespace': kubernetesNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eksClusterArn: pulumi.decodeInput(
        map['eksClusterArn'],
        pulumi.decodeString,
      ),
      kubernetesNamespace: pulumi.decodeInput(
        map['kubernetesNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
