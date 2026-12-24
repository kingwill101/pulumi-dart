// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_node_config_containerd_config_registry_host_host_client_cert.dart';
import 'get_cluster_node_pool_node_config_containerd_config_registry_host_host_client_key.dart';

class const GetClusterNodePoolNodeConfigContainerdConfigRegistryHostHostClient({
  /// Configures the client certificate.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigContainerdConfigRegistryHostHostClientCert>
  >
  certs,

  /// Configures the client private key.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigContainerdConfigRegistryHostHostClientKey>
  >
  keys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolNodeConfigContainerdConfigRegistryHostHostClientCert
            >,
            List<Map<String, dynamic>>
          >(
            certs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigContainerdConfigRegistryHostHostClientCert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keys':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolNodeConfigContainerdConfigRegistryHostHostClientKey
            >,
            List<Map<String, dynamic>>
          >(
            keys,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigContainerdConfigRegistryHostHostClientKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certs: pulumi.decodeInput(
        map['certs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigContainerdConfigRegistryHostHostClientCert
              .fromMap,
        ),
      ),
      keys: pulumi.decodeInput(
        map['keys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigContainerdConfigRegistryHostHostClientKey
              .fromMap,
        ),
      ),
    );
  }
}
