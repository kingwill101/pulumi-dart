// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_cluster_default_node_pool_node_network_profile_allowed_host_port.dart';

class const KubernetesClusterDefaultNodePoolNodeNetworkProfile({
  /// One or more `allowedHostPorts` blocks as defined below.
  final pulumi.Input<
    List<KubernetesClusterDefaultNodePoolNodeNetworkProfileAllowedHostPort>?
  >?
  allowedHostPorts,

  /// A list of Application Security Group IDs which should be associated with this Node Pool.
  final pulumi.Input<List<String>?>? applicationSecurityGroupIds,

  /// Specifies a mapping of tags to the instance-level public IPs. Changing this forces a new resource to be created.
  final pulumi.Input<Map<String, String>?>? nodePublicIpTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedHostPorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              KubernetesClusterDefaultNodePoolNodeNetworkProfileAllowedHostPort
            >,
            List<Map<String, dynamic>>
          >(
            allowedHostPorts,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesClusterDefaultNodePoolNodeNetworkProfileAllowedHostPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'applicationSecurityGroupIds': ?applicationSecurityGroupIds,
      'nodePublicIpTags': ?nodePublicIpTags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedHostPorts: pulumi.decodeOptionalInput(
        map['allowedHostPorts'],
        (value) => pulumi.decodeObjectList(
          value,
          KubernetesClusterDefaultNodePoolNodeNetworkProfileAllowedHostPort
              .fromMap,
        ),
      ),
      applicationSecurityGroupIds: pulumi.decodeOptionalInput(
        map['applicationSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nodePublicIpTags: pulumi.decodeOptionalInput(
        map['nodePublicIpTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
