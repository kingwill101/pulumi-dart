// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_default_node_config_default_containerd_config_registry_host_host_client_cert.dart';
import 'get_cluster_node_pool_default_node_config_default_containerd_config_registry_host_host_client_key.dart';

class const GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostClient({
  /// Configures the client certificate.
  required final pulumi.Input<
    List<
      GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostClientCert
    >
  >
  certs,

  /// Configures the client private key.
  required final pulumi.Input<
    List<
      GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostClientKey
    >
  >
  keys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostClientCert
            >,
            List<Map<String, dynamic>>
          >(
            certs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostClientCert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keys':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostClientKey
            >,
            List<Map<String, dynamic>>
          >(
            keys,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostClientKey,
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
          GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostClientCert
              .fromMap,
        ),
      ),
      keys: pulumi.decodeInput(
        map['keys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHostClientKey
              .fromMap,
        ),
      ),
    );
  }
}
