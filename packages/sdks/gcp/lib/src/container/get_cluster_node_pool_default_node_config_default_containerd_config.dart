// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_default_node_config_default_containerd_config_private_registry_access_config.dart';
import 'get_cluster_node_pool_default_node_config_default_containerd_config_registry_host.dart';
import 'get_cluster_node_pool_default_node_config_default_containerd_config_writable_cgroup.dart';

class const GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfig({
  /// Parameters for private container registries configuration.
  required final pulumi.Input<
    List<
      GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigPrivateRegistryAccessConfig
    >
  >
  privateRegistryAccessConfigs,

  /// Configures containerd registry host configuration. Each registryHosts entry represents a hosts.toml file.
  required final pulumi.Input<
    List<GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHost>
  >
  registryHosts,

  /// Parameters for writable cgroups configuration.
  required final pulumi.Input<
    List<
      GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigWritableCgroup
    >
  >
  writableCgroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateRegistryAccessConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigPrivateRegistryAccessConfig
            >,
            List<Map<String, dynamic>>
          >(
            privateRegistryAccessConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigPrivateRegistryAccessConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'registryHosts':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHost
            >,
            List<Map<String, dynamic>>
          >(
            registryHosts,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHost,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'writableCgroups':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigWritableCgroup
            >,
            List<Map<String, dynamic>>
          >(
            writableCgroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigWritableCgroup,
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
          GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigPrivateRegistryAccessConfig
              .fromMap,
        ),
      ),
      registryHosts: pulumi.decodeInput(
        map['registryHosts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHost
              .fromMap,
        ),
      ),
      writableCgroups: pulumi.decodeInput(
        map['writableCgroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigWritableCgroup
              .fromMap,
        ),
      ),
    );
  }
}
