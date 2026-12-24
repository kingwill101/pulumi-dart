// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_pool_node_config_containerd_config_registry_host_host_ca.dart';
import 'node_pool_node_config_containerd_config_registry_host_host_client.dart';
import 'node_pool_node_config_containerd_config_registry_host_host_header.dart';

class const NodePoolNodeConfigContainerdConfigRegistryHostHost({
  /// Represent the capabilities of the registry host, specifying what operations a host is capable of performing.
  final pulumi.Input<List<String>?>? capabilities,

  /// Configures the registry host certificate.
  final pulumi.Input<
    List<NodePoolNodeConfigContainerdConfigRegistryHostHostCa>?
  >?
  cas,

  /// Configures the registry host client certificate and key.
  final pulumi.Input<
    List<NodePoolNodeConfigContainerdConfigRegistryHostHostClient>?
  >?
  clients,

  /// Specifies the maximum duration allowed for a connection attempt to complete.
  final pulumi.Input<String?>? dialTimeout,

  /// Configures the registry host headers.
  final pulumi.Input<
    List<NodePoolNodeConfigContainerdConfigRegistryHostHostHeader>?
  >?
  headers,

  /// Configures the registry host/mirror.
  required final pulumi.Input<String> host,

  /// Indicate the host's API root endpoint is defined in the URL path rather than by the API specification.
  final pulumi.Input<bool?>? overridePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities': ?capabilities,
      'cas':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodePoolNodeConfigContainerdConfigRegistryHostHostCa>,
            List<Map<String, dynamic>>
          >(
            cas,
            (value) =>
                pulumi.Input.encodeList<
                  NodePoolNodeConfigContainerdConfigRegistryHostHostCa,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clients':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodePoolNodeConfigContainerdConfigRegistryHostHostClient>,
            List<Map<String, dynamic>>
          >(
            clients,
            (value) =>
                pulumi.Input.encodeList<
                  NodePoolNodeConfigContainerdConfigRegistryHostHostClient,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dialTimeout': ?dialTimeout,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodePoolNodeConfigContainerdConfigRegistryHostHostHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  NodePoolNodeConfigContainerdConfigRegistryHostHostHeader,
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
          NodePoolNodeConfigContainerdConfigRegistryHostHostCa.fromMap,
        ),
      ),
      clients: pulumi.decodeOptionalInput(
        map['clients'],
        (value) => pulumi.decodeObjectList(
          value,
          NodePoolNodeConfigContainerdConfigRegistryHostHostClient.fromMap,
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
          NodePoolNodeConfigContainerdConfigRegistryHostHostHeader.fromMap,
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
