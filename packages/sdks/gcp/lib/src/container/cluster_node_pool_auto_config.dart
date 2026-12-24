// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_node_pool_auto_config_linux_node_config.dart';
import 'cluster_node_pool_auto_config_network_tags.dart';
import 'cluster_node_pool_auto_config_node_kubelet_config.dart';

class const ClusterNodePoolAutoConfig({
  /// Linux system configuration for the cluster's automatically provisioned node pools. Only `cgroupMode` and `nodeKernelModuleLoading` fields are supported in `nodePoolAutoConfig`. Structure is documented below.
  final pulumi.Input<ClusterNodePoolAutoConfigLinuxNodeConfig?>?
  linuxNodeConfig,

  /// The network tag config for the cluster's automatically provisioned node pools. Structure is documented below.
  final pulumi.Input<ClusterNodePoolAutoConfigNetworkTags?>? networkTags,

  /// Kubelet configuration for Autopilot clusters. Currently, only `insecureKubeletReadonlyPortEnabled` is supported here.
  /// Structure is documented below.
  final pulumi.Input<ClusterNodePoolAutoConfigNodeKubeletConfig?>?
  nodeKubeletConfig,

  /// A map of resource manager tag keys and values to be attached to the nodes for managing Compute Engine firewalls using Network Firewall Policies. Tags must be according to specifications found [here](https://cloud.google.com/vpc/docs/tags-firewalls-overview#specifications). A maximum of 5 tag key-value pairs can be specified. Existing tags will be replaced with new values. Tags must be in one of the following formats ([KEY]=[VALUE]) 1. `tagKeys/{tag_key_id}=tagValues/{tag_value_id}` 2. `{org_id}/{tag_key_name}={tag_value_name}` 3. `{project_id}/{tag_key_name}={tag_value_name}`.
  final pulumi.Input<Map<String, String>?>? resourceManagerTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linuxNodeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodePoolAutoConfigLinuxNodeConfig,
            Map<String, dynamic>
          >(linuxNodeConfig, (value) => value.toMap()),
      'networkTags':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodePoolAutoConfigNetworkTags,
            Map<String, dynamic>
          >(networkTags, (value) => value.toMap()),
      'nodeKubeletConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodePoolAutoConfigNodeKubeletConfig,
            Map<String, dynamic>
          >(nodeKubeletConfig, (value) => value.toMap()),
      'resourceManagerTags': ?resourceManagerTags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linuxNodeConfig: pulumi.decodeOptionalObjectInput(
        map['linuxNodeConfig'],
        ClusterNodePoolAutoConfigLinuxNodeConfig.fromMap,
      ),
      networkTags: pulumi.decodeOptionalObjectInput(
        map['networkTags'],
        ClusterNodePoolAutoConfigNetworkTags.fromMap,
      ),
      nodeKubeletConfig: pulumi.decodeOptionalObjectInput(
        map['nodeKubeletConfig'],
        ClusterNodePoolAutoConfigNodeKubeletConfig.fromMap,
      ),
      resourceManagerTags: pulumi.decodeOptionalInput(
        map['resourceManagerTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
