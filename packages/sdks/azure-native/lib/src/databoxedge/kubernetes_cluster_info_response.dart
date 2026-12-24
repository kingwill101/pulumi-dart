// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'etcd_info_response.dart';
import 'node_info_response.dart';

/// Kubernetes cluster configuration
class const KubernetesClusterInfoResponse({
  /// Etcd configuration
  required final pulumi.Input<EtcdInfoResponse> etcdInfo,

  /// Kubernetes cluster nodes
  required final pulumi.Input<List<NodeInfoResponse>> nodes,

  /// Kubernetes cluster version
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etcdInfo':
          pulumi.Input.mapInputValue<EtcdInfoResponse, Map<String, dynamic>>(
            etcdInfo,
            (value) => value.toMap(),
          ),
      'nodes':
          pulumi.Input.mapInputValue<
            List<NodeInfoResponse>,
            List<Map<String, dynamic>>
          >(
            nodes,
            (value) =>
                pulumi.Input.encodeList<NodeInfoResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etcdInfo: pulumi.decodeObjectInput(
        map['etcdInfo'],
        EtcdInfoResponse.fromMap,
      ),
      nodes: pulumi.decodeInput(
        map['nodes'],
        (value) => pulumi.decodeObjectList(value, NodeInfoResponse.fromMap),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
