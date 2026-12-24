// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_node_pool_defaults_node_config_defaults_containerd_config_registry_host_host_ca.dart';
import 'cluster_node_pool_defaults_node_config_defaults_containerd_config_registry_host_host_client.dart';
import 'cluster_node_pool_defaults_node_config_defaults_containerd_config_registry_host_host_header.dart';

class const ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHost({
  /// Represent the capabilities of the registry host, specifying what operations a host is capable of performing. Valid values include `HOST_CAPABILITY_PULL`, `HOST_CAPABILITY_RESOLVE`, `HOST_CAPABILITY_PUSH`.
  final pulumi.Input<List<String>?>? capabilities,

  /// Configures the registry host certificate. Contains `gcpSecretManagerSecretUri` (Optional).
  final pulumi.Input<
    List<
      ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostCa
    >?
  >?
  cas,

  /// Configures the registry host client certificate and key. Contains `cert` (Required) with `gcpSecretManagerSecretUri` (Optional) and `key` (Optional) with `gcpSecretManagerSecretUri` (Optional).
  ///
  /// Example:
  final pulumi.Input<
    List<
      ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostClient
    >?
  >?
  clients,

  /// Specifies the maximum duration allowed for a connection attempt to complete.
  final pulumi.Input<String?>? dialTimeout,

  /// Configures the registry host headers. Each header contains `key` (Required, string) and `value` (Required, list of strings).
  final pulumi.Input<
    List<
      ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostHeader
    >?
  >?
  headers,

  /// Configures the registry host/mirror.
  required final pulumi.Input<String> host,

  /// Indicates the host's API root endpoint is defined in the URL path rather than by the API specification.
  final pulumi.Input<bool?>? overridePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities': ?capabilities,
      'cas':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostCa
            >,
            List<Map<String, dynamic>>
          >(
            cas,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostCa,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clients':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostClient
            >,
            List<Map<String, dynamic>>
          >(
            clients,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostClient,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dialTimeout': ?dialTimeout,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostHeader
            >,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'host': host,
      'overridePath': ?overridePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeOptionalInput(
        map['capabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cas: pulumi.decodeOptionalInput(
        map['cas'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostCa
              .fromMap,
        ),
      ),
      clients: pulumi.decodeOptionalInput(
        map['clients'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostClient
              .fromMap,
        ),
      ),
      dialTimeout: pulumi.decodeOptionalInput(
        map['dialTimeout'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostHeader
              .fromMap,
        ),
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      overridePath: pulumi.decodeOptionalInput(
        map['overridePath'],
        pulumi.decodeBool,
      ),
    );
  }
}
