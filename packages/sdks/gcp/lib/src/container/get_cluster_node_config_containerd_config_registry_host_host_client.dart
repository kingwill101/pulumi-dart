// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_config_containerd_config_registry_host_host_client_cert.dart';
import 'get_cluster_node_config_containerd_config_registry_host_host_client_key.dart';

class const GetClusterNodeConfigContainerdConfigRegistryHostHostClient({
  /// Configures the client certificate.
  required final pulumi.Input<
    List<GetClusterNodeConfigContainerdConfigRegistryHostHostClientCert>
  >
  certs,

  /// Configures the client private key.
  required final pulumi.Input<
    List<GetClusterNodeConfigContainerdConfigRegistryHostHostClientKey>
  >
  keys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certs':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodeConfigContainerdConfigRegistryHostHostClientCert
            >,
            List<Map<String, dynamic>>
          >(
            certs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigContainerdConfigRegistryHostHostClientCert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keys':
          pulumi.Input.mapInputValue<
            List<GetClusterNodeConfigContainerdConfigRegistryHostHostClientKey>,
            List<Map<String, dynamic>>
          >(
            keys,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodeConfigContainerdConfigRegistryHostHostClientKey,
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
          GetClusterNodeConfigContainerdConfigRegistryHostHostClientCert
              .fromMap,
        ),
      ),
      keys: pulumi.decodeInput(
        map['keys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodeConfigContainerdConfigRegistryHostHostClientKey.fromMap,
        ),
      ),
    );
  }
}
