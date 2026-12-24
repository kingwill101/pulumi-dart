// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_cluster_trusted_access_role_binding_cluster_trusted_access_role_binding_args_doc}
/// The set of arguments for ClusterTrustedAccessRoleBinding.
/// {@endtemplate}
/// {@macro pulumi_containerservice_cluster_trusted_access_role_binding_cluster_trusted_access_role_binding_args_doc}
class const ClusterTrustedAccessRoleBindingArgs({
  /// Specifies the Kubernetes Cluster Id within which this Kubernetes Cluster Trusted Access Role Binding should exist. Changing this forces a new Kubernetes Cluster Trusted Access Role Binding to be created.
  required final pulumi.Input<String> kubernetesClusterId,

  /// Specifies the name of this Kubernetes Cluster Trusted Access Role Binding. Changing this forces a new Kubernetes Cluster Trusted Access Role Binding to be created.
  final pulumi.Input<String?>? name,

  /// A list of roles to bind, each item is a resource type qualified role name.
  required final pulumi.Input<List<String>> roles,

  /// The ARM resource ID of source resource that trusted access is configured for. Changing this forces a new Kubernetes Cluster Trusted Access Role Binding to be created.
  required final pulumi.Input<String> sourceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetesClusterId': kubernetesClusterId,
      'name': ?name,
      'roles': roles,
      'sourceResourceId': sourceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubernetesClusterId: pulumi.decodeInput(
        map['kubernetesClusterId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      roles: pulumi.decodeInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceResourceId: pulumi.decodeInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
