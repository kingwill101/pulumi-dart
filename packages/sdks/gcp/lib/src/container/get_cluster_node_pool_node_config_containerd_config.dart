// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_node_config_containerd_config_private_registry_access_config.dart';
import 'get_cluster_node_pool_node_config_containerd_config_registry_host.dart';
import 'get_cluster_node_pool_node_config_containerd_config_writable_cgroup.dart';

class const GetClusterNodePoolNodeConfigContainerdConfig({
  /// Parameters for private container registries configuration.
  required final pulumi.Input<
    List<
      GetClusterNodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfig
    >
  >
  privateRegistryAccessConfigs,

  /// Configures containerd registry host configuration. Each registryHosts entry represents a hosts.toml file.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigContainerdConfigRegistryHost>
  >
  registryHosts,

  /// Parameters for writable cgroups configuration.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigContainerdConfigWritableCgroup>
  >
  writableCgroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateRegistryAccessConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfig
            >,
            List<Map<String, dynamic>>
          >(
            privateRegistryAccessConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'registryHosts':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNodeConfigContainerdConfigRegistryHost>,
            List<Map<String, dynamic>>
          >(
            registryHosts,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigContainerdConfigRegistryHost,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'writableCgroups':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNodeConfigContainerdConfigWritableCgroup>,
            List<Map<String, dynamic>>
          >(
            writableCgroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigContainerdConfigWritableCgroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateRegistryAccessConfigs: pulumi.decodeInput(
        map['privateRegistryAccessConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfig
              .fromMap,
        ),
      ),
      registryHosts: pulumi.decodeInput(
        map['registryHosts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigContainerdConfigRegistryHost.fromMap,
        ),
      ),
      writableCgroups: pulumi.decodeInput(
        map['writableCgroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigContainerdConfigWritableCgroup.fromMap,
        ),
      ),
    );
  }
}
