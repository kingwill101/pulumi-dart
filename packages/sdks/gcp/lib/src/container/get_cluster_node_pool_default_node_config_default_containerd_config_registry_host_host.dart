// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_default_node_config_default_containerd_config_registry_host_host_ca.dart';
import 'get_cluster_node_pool_default_node_config_default_containerd_config_registry_host_host_client.dart';
import 'get_cluster_node_pool_default_node_config_default_containerd_config_registry_host_host_header.dart';

class const GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHost({
  /// Represent the capabilities of the registry host, specifying what operations a host is capable of performing.
  required final pulumi.Input<List<String>> capabilities,

  /// Configures the registry host certificate.
  required final pulumi.Input<
    List<
      GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostCa
    >
  >
  cas,

  /// Configures the registry host client certificate and key.
  required final pulumi.Input<
    List<
      GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostClient
    >
  >
  clients,

  /// Specifies the maximum duration allowed for a connection attempt to complete.
  required final pulumi.Input<String> dialTimeout,

  /// Configures the registry host headers.
  required final pulumi.Input<
    List<
      GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostHeader
    >
  >
  headers,

  /// Configures the registry host/mirror.
  required final pulumi.Input<String> host,

  /// Indicate the host's API root endpoint is defined in the URL path rather than by the API specification.
  required final pulumi.Input<bool> overridePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities': capabilities,
      'cas':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostCa
            >,
            List<Map<String, dynamic>>
          >(
            cas,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostCa,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clients':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostClient
            >,
            List<Map<String, dynamic>>
          >(
            clients,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostClient,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dialTimeout': dialTimeout,
      'headers':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostHeader
            >,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'host': host,
      'overridePath': overridePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeInput(
        map['capabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cas: pulumi.decodeInput(
        map['cas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostCa
              .fromMap,
        ),
      ),
      clients: pulumi.decodeInput(
        map['clients'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostClient
              .fromMap,
        ),
      ),
      dialTimeout: pulumi.decodeInput(map['dialTimeout'], pulumi.decodeString),
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostHeader
              .fromMap,
        ),
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      overridePath: pulumi.decodeInput(map['overridePath'], pulumi.decodeBool),
    );
  }
}
