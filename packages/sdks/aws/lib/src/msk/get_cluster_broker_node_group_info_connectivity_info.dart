// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_broker_node_group_info_connectivity_info_public_access.dart';
import 'get_cluster_broker_node_group_info_connectivity_info_vpc_connectivity.dart';

class const GetClusterBrokerNodeGroupInfoConnectivityInfo({
  /// Network type of the cluster.
  required final pulumi.Input<String> networkType,

  /// Public access configuration. See `publicAccess` Block for details.
  required final pulumi.Input<
    List<GetClusterBrokerNodeGroupInfoConnectivityInfoPublicAccess>
  >
  publicAccesses,

  /// VPC connectivity configuration. See `vpcConnectivity` Block for details.
  required final pulumi.Input<
    List<GetClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivity>
  >
  vpcConnectivities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkType': networkType,
      'publicAccesses':
          pulumi.Input.mapInputValue<
            List<GetClusterBrokerNodeGroupInfoConnectivityInfoPublicAccess>,
            List<Map<String, dynamic>>
          >(
            publicAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterBrokerNodeGroupInfoConnectivityInfoPublicAccess,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcConnectivities':
          pulumi.Input.mapInputValue<
            List<GetClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivity>,
            List<Map<String, dynamic>>
          >(
            vpcConnectivities,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkType: pulumi.decodeInput(map['networkType'], pulumi.decodeString),
      publicAccesses: pulumi.decodeInput(
        map['publicAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterBrokerNodeGroupInfoConnectivityInfoPublicAccess.fromMap,
        ),
      ),
      vpcConnectivities: pulumi.decodeInput(
        map['vpcConnectivities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivity.fromMap,
        ),
      ),
    );
  }
}
