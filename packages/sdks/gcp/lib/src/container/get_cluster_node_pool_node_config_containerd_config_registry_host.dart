// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_node_config_containerd_config_registry_host_host.dart';

class const GetClusterNodePoolNodeConfigContainerdConfigRegistryHost({
  /// Configures a list of host-specific configurations for the server.
  required final pulumi.Input<
    List<GetClusterNodePoolNodeConfigContainerdConfigRegistryHostHost>
  >
  hosts,

  /// Defines the host name of the registry server.
  required final pulumi.Input<String> server,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hosts':
          pulumi.Input.mapInputValue<
            List<GetClusterNodePoolNodeConfigContainerdConfigRegistryHostHost>,
            List<Map<String, dynamic>>
          >(
            hosts,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolNodeConfigContainerdConfigRegistryHostHost,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'server': server,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hosts: pulumi.decodeInput(
        map['hosts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolNodeConfigContainerdConfigRegistryHostHost.fromMap,
        ),
      ),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
    );
  }
}
