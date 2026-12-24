// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ClusterTrustedAccessRoleBinding resources.
class const ClusterTrustedAccessRoleBindingState({
  /// Specifies the Kubernetes Cluster Id within which this Kubernetes Cluster Trusted Access Role Binding should exist. Changing this forces a new Kubernetes Cluster Trusted Access Role Binding to be created.
  final pulumi.Input<String?>? kubernetesClusterId,

  /// Specifies the name of this Kubernetes Cluster Trusted Access Role Binding. Changing this forces a new Kubernetes Cluster Trusted Access Role Binding to be created.
  final pulumi.Input<String?>? name,

  /// A list of roles to bind, each item is a resource type qualified role name.
  final pulumi.Input<List<String>?>? roles,

  /// The ARM resource ID of source resource that trusted access is configured for. Changing this forces a new Kubernetes Cluster Trusted Access Role Binding to be created.
  final pulumi.Input<String?>? sourceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetesClusterId': ?kubernetesClusterId,
      'name': ?name,
      'roles': ?roles,
      'sourceResourceId': ?sourceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubernetesClusterId: pulumi.decodeOptionalInput(
        map['kubernetesClusterId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceResourceId: pulumi.decodeOptionalInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
