// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_cluster_info.dart';
import 'kubernetes_role_resources.dart';

/// {@template pulumi_databoxedge_kubernetes_role_args_doc}
/// The set of arguments for KubernetesRole.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_kubernetes_role_args_doc}
class const KubernetesRoleArgs({
  /// The device name.
  required final pulumi.Input<String> deviceName,

  /// Host OS supported by the Kubernetes role.
  required final pulumi.Input<dynamic> hostPlatform,

  /// Role type.
  /// Expected value is 'Kubernetes'.
  required final pulumi.Input<String> kind,

  /// Kubernetes cluster configuration
  required final pulumi.Input<KubernetesClusterInfo> kubernetesClusterInfo,

  /// Kubernetes role resources
  required final pulumi.Input<KubernetesRoleResources> kubernetesRoleResources,

  /// The role name.
  final pulumi.Input<String?>? name,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// Role status.
  required final pulumi.Input<dynamic> roleStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': deviceName,
      'hostPlatform': hostPlatform,
      'kind': kind,
      'kubernetesClusterInfo':
          pulumi.Input.mapInputValue<
            KubernetesClusterInfo,
            Map<String, dynamic>
          >(kubernetesClusterInfo, (value) => value.toMap()),
      'kubernetesRoleResources':
          pulumi.Input.mapInputValue<
            KubernetesRoleResources,
            Map<String, dynamic>
          >(kubernetesRoleResources, (value) => value.toMap()),
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'roleStatus': roleStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      hostPlatform: pulumi.decodeInput(map['hostPlatform'], (value) => value),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      kubernetesClusterInfo: pulumi.decodeObjectInput(
        map['kubernetesClusterInfo'],
        KubernetesClusterInfo.fromMap,
      ),
      kubernetesRoleResources: pulumi.decodeObjectInput(
        map['kubernetesRoleResources'],
        KubernetesRoleResources.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roleStatus: pulumi.decodeInput(map['roleStatus'], (value) => value),
    );
  }
}
