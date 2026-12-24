// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_node_pool_node_config_containerd_config_registry_host_host_client_cert.dart';
import 'cluster_node_pool_node_config_containerd_config_registry_host_host_client_key.dart';

class const ClusterNodePoolNodeConfigContainerdConfigRegistryHostHostClient({
  /// Configures the client certificate.
  required final pulumi.Input<
    ClusterNodePoolNodeConfigContainerdConfigRegistryHostHostClientCert
  >
  cert,

  /// Configures the client private key.
  final pulumi.Input<
    ClusterNodePoolNodeConfigContainerdConfigRegistryHostHostClientKey?
  >?
  key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cert':
          pulumi.Input.mapInputValue<
            ClusterNodePoolNodeConfigContainerdConfigRegistryHostHostClientCert,
            Map<String, dynamic>
          >(cert, (value) => value.toMap()),
      'key':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodePoolNodeConfigContainerdConfigRegistryHostHostClientKey,
            Map<String, dynamic>
          >(key, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cert: pulumi.decodeObjectInput(
        map['cert'],
        ClusterNodePoolNodeConfigContainerdConfigRegistryHostHostClientCert
            .fromMap,
      ),
      key: pulumi.decodeOptionalObjectInput(
        map['key'],
        ClusterNodePoolNodeConfigContainerdConfigRegistryHostHostClientKey
            .fromMap,
      ),
    );
  }
}
