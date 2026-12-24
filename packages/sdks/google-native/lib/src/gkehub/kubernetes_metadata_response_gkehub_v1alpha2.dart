// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// KubernetesMetadata provides informational metadata for Memberships that are created from Kubernetes Endpoints (currently, these are equivalent to Kubernetes clusters).
class const KubernetesMetadataResponseGkehubV1alpha2({
  /// Kubernetes API server version string as reported by '/version'.
  required final pulumi.Input<String> kubernetesApiServerVersion,

  /// The total memory capacity as reported by the sum of all Kubernetes nodes resources, defined in MB.
  required final pulumi.Input<int> memoryMb,

  /// Node count as reported by Kubernetes nodes resources.
  required final pulumi.Input<int> nodeCount,

  /// Node providerID as reported by the first node in the list of nodes on the Kubernetes endpoint. On Kubernetes platforms that support zero-node clusters (like GKE-on-GCP), the node_count will be zero and the node_provider_id will be empty.
  required final pulumi.Input<String> nodeProviderId,

  /// The time at which these details were last updated. This update_time is different from the Membership-level update_time since EndpointDetails are updated internally for API consumers.
  required final pulumi.Input<String> updateTime,

  /// vCPU count as reported by Kubernetes nodes resources.
  required final pulumi.Input<int> vcpuCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetesApiServerVersion': kubernetesApiServerVersion,
      'memoryMb': memoryMb,
      'nodeCount': nodeCount,
      'nodeProviderId': nodeProviderId,
      'updateTime': updateTime,
      'vcpuCount': vcpuCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubernetesApiServerVersion: pulumi.decodeInput(
        map['kubernetesApiServerVersion'],
        pulumi.decodeString,
      ),
      memoryMb: pulumi.decodeInput(map['memoryMb'], pulumi.decodeInt),
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeInt),
      nodeProviderId: pulumi.decodeInput(
        map['nodeProviderId'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
      vcpuCount: pulumi.decodeInput(map['vcpuCount'], pulumi.decodeInt),
    );
  }
}
