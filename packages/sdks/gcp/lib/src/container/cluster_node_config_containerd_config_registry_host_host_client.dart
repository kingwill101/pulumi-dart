// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_node_config_containerd_config_registry_host_host_client_cert.dart';
import 'cluster_node_config_containerd_config_registry_host_host_client_key.dart';

class const ClusterNodeConfigContainerdConfigRegistryHostHostClient({
  /// Configures the client certificate.
  required final pulumi.Input<
    ClusterNodeConfigContainerdConfigRegistryHostHostClientCert
  >
  cert,

  /// Configures the client private key.
  final pulumi.Input<
    ClusterNodeConfigContainerdConfigRegistryHostHostClientKey?
  >?
  key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cert':
          pulumi.Input.mapInputValue<
            ClusterNodeConfigContainerdConfigRegistryHostHostClientCert,
            Map<String, dynamic>
          >(cert, (value) => value.toMap()),
      'key':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeConfigContainerdConfigRegistryHostHostClientKey,
            Map<String, dynamic>
          >(key, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cert: pulumi.decodeObjectInput(
        map['cert'],
        ClusterNodeConfigContainerdConfigRegistryHostHostClientCert.fromMap,
      ),
      key: pulumi.decodeOptionalObjectInput(
        map['key'],
        ClusterNodeConfigContainerdConfigRegistryHostHostClientKey.fromMap,
      ),
    );
  }
}
