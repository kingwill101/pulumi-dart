// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_node_pool_defaults_node_config_defaults_containerd_config_registry_host_host.dart';

class const ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHost({
  /// Configures a list of host-specific configurations for the server:
  final pulumi.Input<
    List<
      ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHost
    >?
  >?
  hosts,

  /// Defines the host name of the registry server.
  required final pulumi.Input<String> server,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hosts':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHost
            >,
            List<Map<String, dynamic>>
          >(
            hosts,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHost,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'server': server,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterNodePoolDefaultsNodeConfigDefaultsContainerdConfigRegistryHostHost
              .fromMap,
        ),
      ),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
    );
  }
}
