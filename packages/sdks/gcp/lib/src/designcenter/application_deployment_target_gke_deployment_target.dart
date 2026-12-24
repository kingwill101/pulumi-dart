// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationDeploymentTargetGkeDeploymentTarget({
  /// The self link of the cluster where the GKE based application is
  /// deployed.
  required final pulumi.Input<String> clusterSelfLink,

  /// The Kubernetes service account in the namespace, such as
  /// `default`.
  required final pulumi.Input<String> kubernetesServiceAccount,

  /// Whether to create the Kubernetes service account. If `true`, the
  /// service account is created in the namespace. If `false`, the
  /// service account must already exist in the namespace.
  final pulumi.Input<bool?>? kubernetesServiceAccountCreation,

  /// The namespace where the application is deployed.
  required final pulumi.Input<String> namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterSelfLink': clusterSelfLink,
      'kubernetesServiceAccount': kubernetesServiceAccount,
      'kubernetesServiceAccountCreation': ?kubernetesServiceAccountCreation,
      'namespace': namespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterSelfLink: pulumi.decodeInput(
        map['clusterSelfLink'],
        pulumi.decodeString,
      ),
      kubernetesServiceAccount: pulumi.decodeInput(
        map['kubernetesServiceAccount'],
        pulumi.decodeString,
      ),
      kubernetesServiceAccountCreation: pulumi.decodeOptionalInput(
        map['kubernetesServiceAccountCreation'],
        pulumi.decodeBool,
      ),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
    );
  }
}
