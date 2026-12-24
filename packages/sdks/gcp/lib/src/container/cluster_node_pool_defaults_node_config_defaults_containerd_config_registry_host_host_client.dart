// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_node_pool_defaults_node_config_defaults_containerd_config_registry_host_host_client_cert.dart';
import 'cluster_node_pool_defaults_node_config_defaults_containerd_config_registry_host_host_client_key.dart';

class const ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostClient({
  /// Configures the client certificate.
  required final pulumi.Input<
    ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostClientCert
  >
  cert,

  /// Configures the client private key.
  final pulumi.Input<
    ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostClientKey?
  >?
  key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cert':
          pulumi.Input.mapInputValue<
            ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostClientCert,
            Map<String, dynamic>
          >(cert, (value) => value.toMap()),
      'key':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostClientKey,
            Map<String, dynamic>
          >(key, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cert: pulumi.decodeObjectInput(
        map['cert'],
        ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostClientCert
            .fromMap,
      ),
      key: pulumi.decodeOptionalObjectInput(
        map['key'],
        ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHostClientKey
            .fromMap,
      ),
    );
  }
}
