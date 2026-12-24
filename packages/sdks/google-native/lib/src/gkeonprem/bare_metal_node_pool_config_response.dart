// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_kubelet_config_response.dart';
import 'bare_metal_node_config_response.dart';
import 'node_taint_response.dart';

/// BareMetalNodePoolConfig describes the configuration of all nodes within a given bare metal node pool.
class const BareMetalNodePoolConfigResponse({
  /// The modifiable kubelet configurations for the bare metal machines.
  required final pulumi.Input<BareMetalKubeletConfigResponse> kubeletConfig,

  /// The labels assigned to nodes of this node pool. An object containing a list of key/value pairs. Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  required final pulumi.Input<Map<String, String>> labels,

  /// The list of machine addresses in the bare metal node pool.
  required final pulumi.Input<List<BareMetalNodeConfigResponse>> nodeConfigs,

  /// Specifies the nodes operating system (default: LINUX).
  required final pulumi.Input<String> operatingSystem,

  /// The initial taints assigned to nodes of this node pool.
  required final pulumi.Input<List<NodeTaintResponse>> taints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubeletConfig':
          pulumi.Input.mapInputValue<
            BareMetalKubeletConfigResponse,
            Map<String, dynamic>
          >(kubeletConfig, (value) => value.toMap()),
      'labels': labels,
      'nodeConfigs':
          pulumi.Input.mapInputValue<
            List<BareMetalNodeConfigResponse>,
            List<Map<String, dynamic>>
          >(
            nodeConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalNodeConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operatingSystem': operatingSystem,
      'taints':
          pulumi.Input.mapInputValue<
            List<NodeTaintResponse>,
            List<Map<String, dynamic>>
          >(
            taints,
            (value) =>
                pulumi.Input.encodeList<
                  NodeTaintResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubeletConfig: pulumi.decodeObjectInput(
        map['kubeletConfig'],
        BareMetalKubeletConfigResponse.fromMap,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      nodeConfigs: pulumi.decodeInput(
        map['nodeConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, BareMetalNodeConfigResponse.fromMap),
      ),
      operatingSystem: pulumi.decodeInput(
        map['operatingSystem'],
        pulumi.decodeString,
      ),
      taints: pulumi.decodeInput(
        map['taints'],
        (value) => pulumi.decodeObjectList(value, NodeTaintResponse.fromMap),
      ),
    );
  }
}
