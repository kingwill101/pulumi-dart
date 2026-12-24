// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_auto_config_linux_node_config.dart';
import 'get_cluster_node_pool_auto_config_network_tag.dart';
import 'get_cluster_node_pool_auto_config_node_kubelet_config.dart';

class const GetClusterNodePoolAutoConfig({
  /// Linux node configuration options.
  required final pulumi.Input<List<GetClusterNodePoolAutoConfigLinuxNodeConfig>>
  linuxNodeConfigs,

  /// Collection of Compute Engine network tags that can be applied to a node's underlying VM instance.
  required final pulumi.Input<List<GetClusterNodePoolAutoConfigNetworkTag>>
  networkTags,

  /// Node kubelet configs.
  required final pulumi.Input<
    List<GetClusterNodePoolAutoConfigNodeKubeletConfig>
  >
  nodeKubeletConfigs,

  /// A map of resource manager tags. Resource manager tag keys and values have the same definition as resource manager tags. Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/456. The field is ignored (both PUT & PATCH) when empty.
  required final pulumi.Input<Map<String, String>> resourceManagerTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linuxNodeConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolAutoConfigLinuxNodeConfig>,
            List<Map<String, dynamic>>
          >(
            linuxNodeConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolAutoConfigLinuxNodeConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkTags':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolAutoConfigNetworkTag>,
            List<Map<String, dynamic>>
          >(
            networkTags,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolAutoConfigNetworkTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodeKubeletConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolAutoConfigNodeKubeletConfig>,
            List<Map<String, dynamic>>
          >(
            nodeKubeletConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolAutoConfigNodeKubeletConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceManagerTags': resourceManagerTags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linuxNodeConfigs: pulumi.decodeInput(
        map['linuxNodeConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolAutoConfigLinuxNodeConfig.fromMap,
        ),
      ),
      networkTags: pulumi.decodeInput(
        map['networkTags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolAutoConfigNetworkTag.fromMap,
        ),
      ),
      nodeKubeletConfigs: pulumi.decodeInput(
        map['nodeKubeletConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolAutoConfigNodeKubeletConfig.fromMap,
        ),
      ),
      resourceManagerTags: pulumi.decodeInput(
        map['resourceManagerTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
