// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gke_node_pool_config_response.dart';

/// GKE node pools that Dataproc workloads run on.
class const GkeNodePoolTargetResponse({
  /// The target GKE node pool. Format: 'projects/{project}/locations/{location}/clusters/{cluster}/nodePools/{node_pool}'
  required final pulumi.Input<String> nodePool,

  /// Input only. The configuration for the GKE node pool.If specified, Dataproc attempts to create a node pool with the specified shape. If one with the same name already exists, it is verified against all specified fields. If a field differs, the virtual cluster creation will fail.If omitted, any node pool with the specified name is used. If a node pool with the specified name does not exist, Dataproc create a node pool with default values.This is an input only field. It will not be returned by the API.
  required final pulumi.Input<GkeNodePoolConfigResponse> nodePoolConfig,

  /// The roles associated with the GKE node pool.
  required final pulumi.Input<List<String>> roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodePool': nodePool,
      'nodePoolConfig':
          pulumi.Input.mapInputValue<
            GkeNodePoolConfigResponse,
            Map<String, dynamic>
          >(nodePoolConfig, (value) => value.toMap()),
      'roles': roles,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodePool: pulumi.decodeInput(map['nodePool'], pulumi.decodeString),
      nodePoolConfig: pulumi.decodeObjectInput(
        map['nodePoolConfig'],
        GkeNodePoolConfigResponse.fromMap,
      ),
      roles: pulumi.decodeInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
