// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_pool_node_config_containerd_config_registry_host_host_client_cert.dart';
import 'node_pool_node_config_containerd_config_registry_host_host_client_key.dart';

class const NodePoolNodeConfigContainerdConfigRegistryHostHostClient({
  /// Configures the client certificate.
  required final pulumi.Input<
    NodePoolNodeConfigContainerdConfigRegistryHostHostClientCert
  >
  cert,

  /// Configures the client private key.
  final pulumi.Input<
    NodePoolNodeConfigContainerdConfigRegistryHostHostClientKey?
  >?
  key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cert':
          pulumi.Input.mapInputValue<
            NodePoolNodeConfigContainerdConfigRegistryHostHostClientCert,
            Map<String, dynamic>
          >(cert, (value) => value.toMap()),
      'key':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolNodeConfigContainerdConfigRegistryHostHostClientKey,
            Map<String, dynamic>
          >(key, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cert: pulumi.decodeObjectInput(
        map['cert'],
        NodePoolNodeConfigContainerdConfigRegistryHostHostClientCert.fromMap,
      ),
      key: pulumi.decodeOptionalObjectInput(
        map['key'],
        NodePoolNodeConfigContainerdConfigRegistryHostHostClientKey.fromMap,
      ),
    );
  }
}
