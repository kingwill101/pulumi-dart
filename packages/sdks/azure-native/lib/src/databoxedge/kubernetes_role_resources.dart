// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_role_compute.dart';
import 'kubernetes_role_storage.dart';

/// Kubernetes role resources
class const KubernetesRoleResources({
  /// Kubernetes role compute resource
  required final pulumi.Input<KubernetesRoleCompute> compute,

  /// Kubernetes role storage resource
  final pulumi.Input<KubernetesRoleStorage?>? storage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compute':
          pulumi.Input.mapInputValue<
            KubernetesRoleCompute,
            Map<String, dynamic>
          >(compute, (value) => value.toMap()),
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesRoleStorage,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compute: pulumi.decodeObjectInput(
        map['compute'],
        KubernetesRoleCompute.fromMap,
      ),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        KubernetesRoleStorage.fromMap,
      ),
    );
  }
}
