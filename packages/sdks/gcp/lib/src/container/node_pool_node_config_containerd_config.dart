// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_pool_node_config_containerd_config_private_registry_access_config.dart';
import 'node_pool_node_config_containerd_config_registry_host.dart';
import 'node_pool_node_config_containerd_config_writable_cgroups.dart';

class const NodePoolNodeConfigContainerdConfig({
  /// Parameters for private container registries configuration.
  final pulumi.Input<
    NodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfig?
  >?
  privateRegistryAccessConfig,

  /// Configures containerd registry host configuration. Each registryHosts entry represents a hosts.toml file.
  final pulumi.Input<List<NodePoolNodeConfigContainerdConfigRegistryHost>?>?
  registryHosts,

  /// Parameters for writable cgroups configuration.
  final pulumi.Input<NodePoolNodeConfigContainerdConfigWritableCgroups?>?
  writableCgroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateRegistryAccessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfig,
            Map<String, dynamic>
          >(privateRegistryAccessConfig, (value) => value.toMap()),
      'registryHosts':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodePoolNodeConfigContainerdConfigRegistryHost>,
            List<Map<String, dynamic>>
          >(
            registryHosts,
            (value) =>
                pulumi.Input.encodeList<
                  NodePoolNodeConfigContainerdConfigRegistryHost,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'writableCgroups':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigContainerdConfigWritableCgroups,
            Map<String, dynamic>
          >(writableCgroups, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateRegistryAccessConfig: pulumi.decodeOptionalObjectInput(
        map['privateRegistryAccessConfig'],
        NodePoolNodeConfigContainerdConfigPrivateRegistryAccessConfig.fromMap,
      ),
      registryHosts: pulumi.decodeOptionalInput(
        map['registryHosts'],
        (value) => pulumi.decodeObjectList(
          value,
          NodePoolNodeConfigContainerdConfigRegistryHost.fromMap,
        ),
      ),
      writableCgroups: pulumi.decodeOptionalObjectInput(
        map['writableCgroups'],
        NodePoolNodeConfigContainerdConfigWritableCgroups.fromMap,
      ),
    );
  }
}
