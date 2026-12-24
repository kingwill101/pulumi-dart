// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_remote_network_config_remote_node_network.dart';
import 'get_cluster_remote_network_config_remote_pod_network.dart';

class const GetClusterRemoteNetworkConfig({
  /// The networks that can contain hybrid nodes.
  required final pulumi.Input<
    List<GetClusterRemoteNetworkConfigRemoteNodeNetwork>
  >
  remoteNodeNetworks,

  /// The networks that can contain pods that run Kubernetes webhooks on hybrid nodes.
  required final pulumi.Input<
    List<GetClusterRemoteNetworkConfigRemotePodNetwork>
  >
  remotePodNetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'remoteNodeNetworks':
          pulumi.Input.mapInputValue<
            List<GetClusterRemoteNetworkConfigRemoteNodeNetwork>,
            List<Map<String, dynamic>>
          >(
            remoteNodeNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterRemoteNetworkConfigRemoteNodeNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'remotePodNetworks':
          pulumi.Input.mapInputValue<
            List<GetClusterRemoteNetworkConfigRemotePodNetwork>,
            List<Map<String, dynamic>>
          >(
            remotePodNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterRemoteNetworkConfigRemotePodNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      remoteNodeNetworks: pulumi.decodeInput(
        map['remoteNodeNetworks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterRemoteNetworkConfigRemoteNodeNetwork.fromMap,
        ),
      ),
      remotePodNetworks: pulumi.decodeInput(
        map['remotePodNetworks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterRemoteNetworkConfigRemotePodNetwork.fromMap,
        ),
      ),
    );
  }
}
