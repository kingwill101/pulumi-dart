// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_broker_node_group_info_connectivity_info_vpc_connectivity_client_authentication.dart';

class const GetClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivity({
  /// Client authentication configuration for VPC connectivity. See `clientAuthentication` Block for details.
  required final pulumi.Input<
    List<
      GetClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivityClientAuthentication
    >
  >
  clientAuthentications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientAuthentications':
          pulumi.Input.mapInputValue<
            List<
              GetClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivityClientAuthentication
            >,
            List<Map<String, dynamic>>
          >(
            clientAuthentications,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivityClientAuthentication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientAuthentications: pulumi.decodeInput(
        map['clientAuthentications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterBrokerNodeGroupInfoConnectivityInfoVpcConnectivityClientAuthentication
              .fromMap,
        ),
      ),
    );
  }
}
