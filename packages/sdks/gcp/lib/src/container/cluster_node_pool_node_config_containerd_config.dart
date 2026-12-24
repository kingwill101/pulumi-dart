// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_node_pool_node_config_containerd_config_private_registry_access_config.dart';
import 'cluster_node_pool_node_config_containerd_config_registry_host.dart';
import 'cluster_node_pool_node_config_containerd_config_writable_cgroups.dart';

class const ClusterNodePoolNodeConfigContainerdConfig({
  /// Configuration for private container registries. There are two fields in this config:
  final pulumi.Input<
    ClusterNodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfig?
  >?
  privateRegistryAccessConfig,

  /// Defines containerd registry host configuration. Each `registryHosts` entry represents a `hosts.toml` file. See [customize containerd configuration in GKE nodes](https://docs.cloud.google.com/kubernetes-engine/docs/how-to/customize-containerd-configuration#registryHosts) for more detail.
  final pulumi.Input<
    List<ClusterNodePoolNodeConfigContainerdConfigRegistryHost>?
  >?
  registryHosts,

  /// Configuration for writable cgroups. This allows containers to have a writable `/sys/fs/cgroup` directory, which is required for some workloads to create their own sub-cgroups. The `writableCgroups` block supports:
  final pulumi.Input<ClusterNodePoolNodeConfigContainerdConfigWritableCgroups?>?
  writableCgroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateRegistryAccessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfig,
            Map<String, dynamic>
          >(privateRegistryAccessConfig, (value) => value.toMap()),
      'registryHosts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterNodePoolNodeConfigContainerdConfigRegistryHost>,
            List<Map<String, dynamic>>
          >(
            registryHosts,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterNodePoolNodeConfigContainerdConfigRegistryHost,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'writableCgroups':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodePoolNodeConfigContainerdConfigWritableCgroups,
            Map<String, dynamic>
          >(writableCgroups, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateRegistryAccessConfig: pulumi.decodeOptionalObjectInput(
        map['privateRegistryAccessConfig'],
        ClusterNodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfig
            .fromMap,
      ),
      registryHosts: pulumi.decodeOptionalInput(
        map['registryHosts'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterNodePoolNodeConfigContainerdConfigRegistryHost.fromMap,
        ),
      ),
      writableCgroups: pulumi.decodeOptionalObjectInput(
        map['writableCgroups'],
        ClusterNodePoolNodeConfigContainerdConfigWritableCgroups.fromMap,
      ),
    );
  }
}
