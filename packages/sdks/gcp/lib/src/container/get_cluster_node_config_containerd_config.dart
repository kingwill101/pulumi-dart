// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_config_containerd_config_private_registry_access_config.dart';
import 'get_cluster_node_config_containerd_config_registry_host.dart';
import 'get_cluster_node_config_containerd_config_writable_cgroup.dart';

class const GetClusterNodeConfigContainerdConfig({
  /// Parameters for private container registries configuration.
  required final pulumi.Input<
    List<GetClusterNodeConfigContainerdConfigPrivateRegistryAccessConfig>
  >
  privateRegistryAccessConfigs,

  /// Configures containerd registry host configuration. Each registryHosts entry represents a hosts.toml file.
  required final pulumi.Input<
    List<GetClusterNodeConfigContainerdConfigRegistryHost>
  >
  registryHosts,

  /// Parameters for writable cgroups configuration.
  required final pulumi.Input<
    List<GetClusterNodeConfigContainerdConfigWritableCgroup>
  >
  writableCgroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateRegistryAccessConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodeConfigContainerdConfigPrivateRegistryAccessConfig
            >,
            List<Map<String, dynamic>>
          >(
            privateRegistryAccessConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigContainerdConfigPrivateRegistryAccessConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'registryHosts':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigContainerdConfigRegistryHost>,
            List<Map<String, dynamic>>
          >(
            registryHosts,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigContainerdConfigRegistryHost,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'writableCgroups':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigContainerdConfigWritableCgroup>,
            List<Map<String, dynamic>>
          >(
            writableCgroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigContainerdConfigWritableCgroup,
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
          GetClusterNodeConfigContainerdConfigPrivateRegistryAccessConfig
              .fromMap,
        ),
      ),
      registryHosts: pulumi.decodeInput(
        map['registryHosts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigContainerdConfigRegistryHost.fromMap,
        ),
      ),
      writableCgroups: pulumi.decodeInput(
        map['writableCgroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigContainerdConfigWritableCgroup.fromMap,
        ),
      ),
    );
  }
}
