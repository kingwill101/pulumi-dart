// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_default_node_config_default_containerd_config_registry_host_host.dart';

class const GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHost({
  /// Configures a list of host-specific configurations for the server.
  required final pulumi.Input<
    List<
      GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHost
    >
  >
  hosts,

  /// Defines the host name of the registry server.
  required final pulumi.Input<String> server,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hosts':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHost
            >,
            List<Map<String, dynamic>>
          >(
            hosts,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHost,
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
          GetClusterNodePoolDefaultNodeConfigDefaultContainerdConfigRegistryHostHost
              .fromMap,
        ),
      ),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
    );
  }
}
