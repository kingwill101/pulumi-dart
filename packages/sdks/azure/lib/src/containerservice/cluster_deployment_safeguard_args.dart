// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_cluster_deployment_safeguard_cluster_deployment_safeguard_args_doc}
/// The set of arguments for ClusterDeploymentSafeguard.
/// {@endtemplate}
/// {@macro pulumi_containerservice_cluster_deployment_safeguard_cluster_deployment_safeguard_args_doc}
class const ClusterDeploymentSafeguardArgs({
  /// A list of Kubernetes namespace names that should be excluded from Deployment Safeguards enforcement. This allows certain namespaces to bypass the configured policies.
  final pulumi.Input<List<String>?>? excludedNamespaces,

  /// Specifies the Kubernetes Cluster ID for which Deployment Safeguards should be configured. Changing this forces a new resource to be created.
  required final pulumi.Input<String> kubernetesClusterId,

  /// The level of Deployment Safeguards enforcement. Possible values are `Warn` and `Enforce`.
  required final pulumi.Input<String> level,

  /// The Pod Security Standards level to enforce. Possible values are `Baseline`, `Privileged`, and `Restricted`. Defaults to `Privileged`.
  final pulumi.Input<String?>? podSecurityStandardsLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedNamespaces': ?excludedNamespaces,
      'kubernetesClusterId': kubernetesClusterId,
      'level': level,
      'podSecurityStandardsLevel': ?podSecurityStandardsLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedNamespaces: pulumi.decodeOptionalInput(
        map['excludedNamespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kubernetesClusterId: pulumi.decodeInput(
        map['kubernetesClusterId'],
        pulumi.decodeString,
      ),
      level: pulumi.decodeInput(map['level'], pulumi.decodeString),
      podSecurityStandardsLevel: pulumi.decodeOptionalInput(
        map['podSecurityStandardsLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
