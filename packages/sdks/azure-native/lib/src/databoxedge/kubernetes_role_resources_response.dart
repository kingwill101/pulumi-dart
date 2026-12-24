// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_role_compute_response.dart';
import 'kubernetes_role_network_response.dart';
import 'kubernetes_role_storage_response.dart';

/// Kubernetes role resources
class const KubernetesRoleResourcesResponse({
  /// Kubernetes role compute resource
  required final pulumi.Input<KubernetesRoleComputeResponse> compute,

  /// Kubernetes role network resource
  required final pulumi.Input<KubernetesRoleNetworkResponse> network,

  /// Kubernetes role storage resource
  final pulumi.Input<KubernetesRoleStorageResponse?>? storage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compute':
          pulumi.Input.mapInputValue<
            KubernetesRoleComputeResponse,
            Map<String, dynamic>
          >(compute, (value) => value.toMap()),
      'network':
          pulumi.Input.mapInputValue<
            KubernetesRoleNetworkResponse,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesRoleStorageResponse,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compute: pulumi.decodeObjectInput(
        map['compute'],
        KubernetesRoleComputeResponse.fromMap,
      ),
      network: pulumi.decodeObjectInput(
        map['network'],
        KubernetesRoleNetworkResponse.fromMap,
      ),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        KubernetesRoleStorageResponse.fromMap,
      ),
    );
  }
}
