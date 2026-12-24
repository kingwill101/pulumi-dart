// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A scope specifier for `CheckSet` objects.
class const ScopeResponse({
  /// Optional. Matches all Kubernetes service accounts in the provided namespace, unless a more specific `kubernetes_service_account` scope already matched.
  required final pulumi.Input<String> kubernetesNamespace,

  /// Optional. Matches a single Kubernetes service account, e.g. `my-namespace:my-service-account`. `kubernetes_service_account` scope is always more specific than `kubernetes_namespace` scope for the same namespace.
  required final pulumi.Input<String> kubernetesServiceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetesNamespace': kubernetesNamespace,
      'kubernetesServiceAccount': kubernetesServiceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubernetesNamespace: pulumi.decodeInput(
        map['kubernetesNamespace'],
        pulumi.decodeString,
      ),
      kubernetesServiceAccount: pulumi.decodeInput(
        map['kubernetesServiceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
