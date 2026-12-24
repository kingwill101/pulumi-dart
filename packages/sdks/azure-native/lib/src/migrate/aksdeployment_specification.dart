// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AKS Deployment Specification.
class const AKSDeploymentSpecification({
  /// Gets or sets the Merged Deployment and service Yaml.
  final pulumi.Input<String?>? kubernetesObjectsYaml,

  /// Gets or sets the load balancer type.
  final pulumi.Input<dynamic>? loadBalancerType,

  /// Gets or sets the replica count to be created in AKS.
  final pulumi.Input<String?>? replicaCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetesObjectsYaml': ?kubernetesObjectsYaml,
      'loadBalancerType': ?loadBalancerType,
      'replicaCount': ?replicaCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubernetesObjectsYaml: pulumi.decodeOptionalInput(
        map['kubernetesObjectsYaml'],
        pulumi.decodeString,
      ),
      loadBalancerType: pulumi.decodeOptionalInput(
        map['loadBalancerType'],
        (value) => value,
      ),
      replicaCount: pulumi.decodeOptionalInput(
        map['replicaCount'],
        pulumi.decodeString,
      ),
    );
  }
}
